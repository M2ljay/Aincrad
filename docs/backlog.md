# Backlog

Open questions and ideas not yet decided. Move items into a plan (and
`decisions.md`) once agreed; delete them once done.

## Done

- Server battery capped at 80% in the BIOS.
- Server setup, steps 1-7: the software stack is running on serverv3.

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
| Does Angel want the Home Assistant app on her phone? Which phone? | Her presence, welcome, alerts; Apple Home sharing |
| Lease: portable AC with window kit, retrofit smart lock, indoor camera | Bedroom AC, entry lock |
| Kitchen pendant: does a standard Hue bulb fit the shade? | Kitchen lighting |
| Utility closet floor size and nearest outlet | Litter-Robot 4 |
| Blind chains: continuous loop? bead size? (3 blinds) | Blind motors |
| LG C9 screen size (55" or 65") | Behind-TV strip length |
| Gaming PC: wired Ethernet port, wake-on-LAN support | "Gaming time" |
| Important email senders | Proton Mail alerts |
| Car and commute? | "Leave by" reminders with traffic |
| What should the morning brief include beyond calendar and weather? | Morning brief |

## Ideas

| Idea | Notes |
|---|---|
| **UPS for the gateway, SLZB-MR1 and network switch** | APC BE600M1, about $86. The V3 stays on a wall outlet (its own battery covers it, and its charger is the power-cut signal). Open questions: is there a separate ONT box (fibre)? Is there already a network switch? Can the gateway and coordinator sit together? |
| **Jarvis HUD dashboard** | A custom Home Assistant dashboard styled as a heads-up display, for the kitchen tablet, phones and the Steam Frame. |
| **VR mode** | "Jarvis, VR mode": lights to a dim glow, robot vacuum held, notifications only for emergencies, AC to a cooler setting (VR gets warm). |
| **Duck media for phone calls** | The Z Fold's Home Assistant app reports call state: pause the TV and lower music when a call comes in. (iPhones don't report this.) |
| **Energy dashboard** | The energy-monitoring plugs plus the AC: see what the electric bill is made of. |
| **Storage** | `/mnt/storage` is nearly full; Jellyfin, Navidrome and a music library will need a second drive. The ROM library isn't backed up (rebuildable, but slow). |
| **Guest mode extras** | A guest dashboard and the guest Wi-Fi details on the kitchen tablet. |
| **Claude continuity** | Turn on memory in claude.ai, or a Claude Project with this repo's key files, so ordinary chats know the setup too. |
