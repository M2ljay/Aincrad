# The server: Minisforum V3 ("serverv3")

Ubuntu Server 26.04, Ryzen 7 8840U, 32 GB RAM, Wi-Fi only, at 192.168.1.109.
RomM already runs there on port 8080. Plenty of power for this stack.

## Before installing Aincrad (one-time, ~10 min)

All commands over SSH on the server.

1. **Give the system disk its space back.** The root volume is 100 GB with
   ~850 GB unallocated. Grow it (safe online, no reboot):
   ```bash
   sudo lvextend -l +100%FREE -r /dev/ubuntu-vg/ubuntu-lv
   df -h /
   ```
2. **Bluetooth** (the AX210 has it; Home Assistant can then see Bluetooth
   sensors and track phones):
   ```bash
   sudo apt install -y bluez
   sudo systemctl enable --now bluetooth
   ```
3. **Clone onto the internal SSD**, not the external drive:
   ```bash
   sudo mkdir -p /srv/aincrad && sudo chown "$USER": /srv/aincrad
   git clone https://github.com/M2ljay/Aincrad.git /srv/aincrad
   ```
   Then continue with Phase 1 in setup.md from inside `/srv/aincrad`.

## Wi-Fi only: what it means

- Home Assistant works fine over Wi-Fi, and the Zigbee coordinator plugs into
  the AT&T gateway, so the Zigbee network doesn't depend on the server's Wi-Fi.
- Still recommended: a **USB-C Ethernet adapter** (~$15) and a cable to the
  gateway, if the server can sit near it. The house brain then never drops off
  Wi-Fi. `70-wired.yaml` in netplan already covers a USB adapter.
- Keep the gateway's "Private fixed" allocation for .109, and add one for the
  Zigbee coordinator too.

## Remote access (phones away from home)

Tailscale is the simplest free option:
```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```
Install Tailscale on both phones, then in the Home Assistant app set the
external URL to `http://serverv3:8123` (or the server's Tailscale IP). Bonus:
RomM becomes reachable away from home the same way.

## Backups (none exist yet, for RomM either)

The external drive is nearly full and the free SSD space is on the same disk,
so neither counts as a backup. Suggested:

- Home Assistant: Settings > System > Backups > set up automatic backups.
- Then copy `/srv/aincrad` and `/srv/romm` (configs, saves, database dump) off
  the machine nightly: to the gaming PC over Samba, or to a cloud bucket.
  Ask Claude to set this up once you've picked a destination.

## Using the tablet's own screen (idea for later)

The V3 has a touchscreen. It could show the Home Assistant dashboard as a
kiosk (a minimal Wayland kiosk with Chromium) and wake when someone walks up.
Worth it only if the server lives somewhere you'd see it.
