#!/usr/bin/env bash
# Nightly backup of what can't be replaced on serverv3:
#   - RomM: database dump, saves/states/uploads (assets), config, compose file
#   - Aincrad: Home Assistant config + its own backups, Zigbee network, secrets
# Not included: the ROM library and BIOS files on /mnt/storage (large, and
# rebuildable), Home Assistant's history database, downloaded voice models.
#
# Runs as root from systemd (aincrad-backup.timer). Settings: /etc/aincrad-backup.conf
# Result is reported to Home Assistant, which alerts on failure.
set -Eeuo pipefail

CONF=${AINCRAD_BACKUP_CONF:-/etc/aincrad-backup.conf}
# shellcheck source=/dev/null
[ -f "$CONF" ] && . "$CONF"

BACKUP_DIR=${BACKUP_DIR:-/srv/backups}
KEEP_LOCAL=${KEEP_LOCAL:-14}
ROMM_DIR=${ROMM_DIR:-/srv/romm}
AINCRAD_DIR=${AINCRAD_DIR:-/srv/aincrad}
ROMM_DB_CONTAINER=${ROMM_DB_CONTAINER:-romm-db}
HA_WEBHOOK=${HA_WEBHOOK:-http://127.0.0.1:8123/api/webhook/aincrad-backup}
HOST_TAG=${HOST_TAG:-$(hostname -s)}
# Status file for Core Health on the gaming PC. Home Assistant serves its www/
# folder without a login at http://<server>:8123/local/core-status.json.
STATUS_FILE=${STATUS_FILE:-$AINCRAD_DIR/homeassistant/www/core-status.json}
STATE_FILE=${STATE_FILE:-$BACKUP_DIR/.status-state}
STORAGE_DIR=${STORAGE_DIR:-/mnt/storage}
ROMM_URL=${ROMM_URL:-http://127.0.0.1:8080}
STARTED_AT=$(date -Is)

STAMP=$(date +%F)
NAME="$HOST_TAG-$STAMP"
mkdir -p "$BACKUP_DIR"
WORK=$(mktemp -d "$BACKUP_DIR/.work.XXXXXX")

json_str() { local v=${1//[\"\\]/}; printf '"%s"' "${v//[$'\t\r\n']/ }"; }

write_status() {  # result(ok|failed) message uploaded_bytes(number or null)
  local failures=0 last_ok="" now; now=$(date -Is)
  # shellcheck source=/dev/null
  [ -f "$STATE_FILE" ] && . "$STATE_FILE"
  if [ "$1" = ok ]; then failures=0; last_ok=$now; else failures=$((failures + 1)); fi
  printf 'failures=%s\nlast_ok=%s\n' "$failures" "$last_ok" > "$STATE_FILE"

  local reachable=false
  curl -fsS -m 5 -o /dev/null "$ROMM_URL" 2>/dev/null && reachable=true
  local free=null total=null health=unknown
  if read -r total free < <(df -B1 --output=size,avail "$STORAGE_DIR" 2>/dev/null | tail -n 1); then
    health=healthy
    [ "$free" -lt $((total / 10)) ] && health=warning
  fi
  local last_json=null; [ -n "$last_ok" ] && last_json=$(json_str "$last_ok")

  mkdir -p "$(dirname "$STATUS_FILE")" || return 0
  cat > "$STATUS_FILE.partial" <<JSON || return 0
{
  "schema": 1,
  "written_at": "$now",
  "server": $(json_str "$HOST_TAG"),
  "backup": {
    "result": "$1",
    "started_at": "$STARTED_AT",
    "finished_at": "$now",
    "message": $(json_str "$2"),
    "uploaded_bytes": $3,
    "consecutive_failures": $failures,
    "last_success_at": $last_json
  },
  "drive": { "label": $(json_str "$STORAGE_DIR"), "health": "$health", "free_bytes": $free, "total_bytes": $total },
  "romm": { "reachable": $reachable, "checked_at": "$now" }
}
JSON
  chmod 644 "$STATUS_FILE.partial" && mv "$STATUS_FILE.partial" "$STATUS_FILE"
}

report() {  # status message size uploaded(true|false)
  local msg=${2//[\"\\]/}
  curl -fsS -m 10 -X POST -H 'Content-Type: application/json' \
    -d "{\"status\":\"$1\",\"message\":\"$msg\",\"size\":\"$3\",\"uploaded\":$4}" \
    "$HA_WEBHOOK" >/dev/null 2>&1 || echo "warning: could not reach Home Assistant" >&2
}

fail() { report fail "$1" "" false; write_status failed "$1" null || true; echo "BACKUP FAILED: $1" >&2; rm -rf "$WORK"; exit 1; }
trap 'fail "step at line $LINENO exited with code $?"' ERR

echo "== RomM database"
docker exec "$ROMM_DB_CONTAINER" sh -c '
  if [ -n "$MARIADB_ROOT_PASSWORD" ]; then
    exec mariadb-dump --all-databases --single-transaction --routines --events -uroot -p"$MARIADB_ROOT_PASSWORD"
  else
    exec mariadb-dump --single-transaction --routines --events -u"$MARIADB_USER" -p"$MARIADB_PASSWORD" "$MARIADB_DATABASE"
  fi' > "$WORK/romm-db.sql"
tail -n 1 "$WORK/romm-db.sql" | grep -q "Dump completed" || fail "RomM database dump is incomplete"

echo "== Archive"
if command -v zstd >/dev/null; then EXT=tar.zst; COMPRESS=(zstd -T0 -q -10); else EXT=tar.gz; COMPRESS=(gzip -6); fi
ARCHIVE="$BACKUP_DIR/$NAME.$EXT"
paths=()
for p in "$ROMM_DIR/assets" "$ROMM_DIR/config" "$ROMM_DIR/docker-compose.yml" "$AINCRAD_DIR"; do
  [ -e "$p" ] && paths+=("${p#/}") || echo "note: $p not found, skipped"
done
tar -C / -cf - \
  --exclude="${AINCRAD_DIR#/}/.git" \
  --exclude="${AINCRAD_DIR#/}/homeassistant/home-assistant_v2.db*" \
  --exclude="${AINCRAD_DIR#/}/voice" \
  --exclude="${AINCRAD_DIR#/}/protonmail" \
  --exclude="${AINCRAD_DIR#/}/mosquitto/log" \
  "${paths[@]}" \
  -C "$WORK" romm-db.sql \
  | "${COMPRESS[@]}" > "$ARCHIVE.partial"
mv "$ARCHIVE.partial" "$ARCHIVE"
chmod 600 "$ARCHIVE"
SIZE=$(du -h "$ARCHIVE" | cut -f1)
echo "created $ARCHIVE ($SIZE)"

echo "== Off-site upload"
UPLOADED=false
if declare -F upload >/dev/null; then
  upload "$ARCHIVE" || fail "upload to Proton Drive failed"
  UPLOADED=true
  if declare -F prune_remote >/dev/null; then prune_remote || echo "warning: remote pruning failed" >&2; fi
else
  echo "no upload() defined in $CONF: kept locally only"
fi

echo "== Keep last $KEEP_LOCAL local copies"
find "$BACKUP_DIR" -maxdepth 1 -name "$HOST_TAG-*.tar.*" -printf '%T@ %p\n' \
  | sort -rn | tail -n +"$((KEEP_LOCAL + 1))" | cut -d' ' -f2- | xargs -r rm -f --

rm -rf "$WORK"
trap - ERR
report ok "backup $NAME complete" "$SIZE" "$UPLOADED"
UP_BYTES=null; [ "$UPLOADED" = true ] && UP_BYTES=$(stat -c %s "$ARCHIVE")
write_status ok "backup $NAME complete" "$UP_BYTES" || echo "warning: could not write $STATUS_FILE" >&2
echo "done"
