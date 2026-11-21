#!/usr/bin/env bash
# Run this on the RomM box and paste the output back to Claude.
# Read-only: it changes nothing.
echo "== OS =="; (cat /etc/os-release 2>/dev/null | head -3) || uname -a
uname -m
echo "== CPU / RAM / disk =="
nproc 2>/dev/null; free -h 2>/dev/null | head -2; df -h / 2>/dev/null | tail -1
echo "== Virtualisation / NAS hints =="
command -v systemd-detect-virt >/dev/null && systemd-detect-virt
[ -f /etc/unraid-version ] && cat /etc/unraid-version
[ -d /usr/syno ] && echo "Synology DSM"
[ -f /etc/version ] && grep -i truenas /etc/version 2>/dev/null
echo "== Docker =="
docker --version 2>/dev/null || echo "docker: not found"
docker compose version 2>/dev/null || echo "docker compose: not found"
docker info --format 'Docker Desktop: {{.OperatingSystem}}' 2>/dev/null
echo "== Running containers =="
docker ps --format '{{.Names}}\t{{.Image}}\t{{.Ports}}' 2>/dev/null
echo "== Ports this stack needs (anything listed is already taken) =="
for p in 8123 1883 8099 5580 1143 1025; do
  (ss -ltn 2>/dev/null || netstat -ltn 2>/dev/null) | grep -q ":$p " && echo "port $p IN USE"
done
echo "== Bluetooth =="
ls /sys/class/bluetooth 2>/dev/null || echo "no bluetooth adapter"
