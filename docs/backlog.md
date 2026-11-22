# Backlog

Open questions and ideas not yet decided. Move items into a plan (and
`decisions.md`) once agreed; delete them once done.

## Done

- Server battery capped at 80% in the BIOS.
- Server setup, steps 1-7: the software stack is running on serverv3.
- Answered: LG C9 is 55"; Angel will use the Home Assistant app (iPhone);
  the kitchen pendant takes a Hue bulb; the Litter-Robot fits the utility
  closet; all blind chains are identical; no important email senders for now;
  UPS questions (fibre built into the gateway, switch and coordinator sit
  with the gateway).

## To do

| Item | Notes |
|---|---|
| Prune remote backups | About 2 GB a year in Proton Drive; not urgent |
| Restore test | Unpack a backup into /tmp and check saves and config are there |
| Bluetooth scanning in Docker | Get Home Assistant's Bluetooth working in the container |
| Leftover keyring processes | Check the headless keyring doesn't leave processes running after each backup |
| Repo: working `upload()` and keyring steps | Copy from serverv3 into `scripts/backup.conf.example` and `docs/backups.md` |

## Open questions

| Question | Needed for |
|---|---|
| Lease rules for a smart lock and an indoor camera | Entry lock, living-room camera |
| Work hours for leave-by reminders: a Work calendar, or a fixed schedule? | "Leave by" with traffic |
| Gaming PC: wired Ethernet port, wake-on-LAN support | "Gaming time" |

## Ideas

| Idea | Notes |
|---|---|
| **"Jarvis, snap"** | A goodnight sequence themed on the Gauntlet: the stones light in turn, then the lights fade out room by room |
| **Gauntlet stones as a status light** | Each stone a status: backup result, alerts, power, etc. |
| **Doom's eyes for away / night mode** | Eyes glow when the house is in secured mode |
| **Shelf night-light** | Presence-triggered low glow from the shelf strips at night |
| **WLED config + snap script** | Once the parts arrive: segments, presets, the snap sequence |
| **VR mode: Frame battery check** | The charging plug shows charging vs full; an actual battery percentage needs an agent on the Frame itself (go-hass-agent on SteamOS is the candidate). VR mode then warns if it's low. |
| **Jarvis HUD dashboard** | A custom Home Assistant dashboard styled as a heads-up display, for the kitchen tablet, phones and the Steam Frame. |
| **VR mode** | "Jarvis, VR mode": lights to a dim glow, robot vacuum held, notifications only for emergencies, AC to a cooler setting (VR gets warm). |
| **Duck media for phone calls** | The Z Fold's Home Assistant app reports call state: pause the TV and lower music when a call comes in. (iPhones don't report this.) |
| **Energy dashboard** | The energy-monitoring plugs plus the AC: see what the electric bill is made of. |
| **Storage** | `/mnt/storage` is nearly full; Jellyfin, Navidrome and a music library will need a second drive. The ROM library isn't backed up (rebuildable, but slow). |
| **Guest mode extras** | A guest dashboard and the guest Wi-Fi details on the kitchen tablet. |
| **Claude continuity** | Turn on memory in claude.ai, or a Claude Project with this repo's key files, so ordinary chats know the setup too. |
