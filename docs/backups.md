# Backups

Every night at about 3:30 the server makes one archive of everything that
can't be replaced, keeps 14 copies locally and sends a copy to Proton Drive
(included in Proton Duo, 1 TB shared). Home Assistant is told the result:
Jarvis alerts both phones if a backup fails or none has succeeded in 36 hours.

## What's in it

| Included | Not included (and why) |
|---|---|
| RomM database (full dump) | ROM library and BIOS on /mnt/storage: ~1.4 TB and rebuildable |
| RomM saves, states, uploads (`/srv/romm/assets`) | RomM metadata/artwork cache: re-downloads on scan |
| RomM config and compose file (holds DB passwords) | Home Assistant's history database: large, not needed to restore |
| All of `/srv/aincrad`: HA config, HA's own backups, Zigbee network keys, `.env`, secrets | Local voice models: re-download automatically |

The archive holds passwords and the Zigbee network key. Proton Drive is
end-to-end encrypted; local copies are root-only (mode 600).

## Set up (one time, over SSH)

1. Grow the disk first if you haven't (see server.md); local copies live in `/srv/backups`.
2. Install the backup job:
   ```bash
   cd /srv/aincrad
   sudo install -m 600 scripts/backup.conf.example /etc/aincrad-backup.conf
   sudo cp systemd/aincrad-backup.* /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now aincrad-backup.timer
   sudo systemctl start aincrad-backup.service      # first run now
   journalctl -u aincrad-backup -n 30               # should end with "done"
   ```
   At this point backups run nightly but stay on the server.
3. Off-site copy to Proton Drive:
   - Install Proton's official Proton Drive CLI for Linux from Proton's
     website, as your normal user (not root), and log in once.
   - Run `proton-drive --help` and send the output to Claude, who will fill in
     the `upload()` and `prune_remote()` lines in `/etc/aincrad-backup.conf`.
     (The CLI is new and still 0.x, so its commands are confirmed on the
     server rather than guessed.)

## Restore

```bash
mkdir /tmp/restore && cd /tmp/restore
zstd -dc /srv/backups/serverv3-YYYY-MM-DD.tar.zst | sudo tar -xf -
#   (use gzip -dc for a .tar.gz)
# Files come back under srv/romm/... and srv/aincrad/...; copy back what you need.
# RomM database, with RomM stopped except the database container:
docker exec -i romm-db sh -c 'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD"' < romm-db.sql
```

Test a restore once after setup: unpack the latest archive into /tmp and check
your saves are there. A backup nobody has restored is only a hope.
