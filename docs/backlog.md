# Backlog

Open questions and ideas not yet decided. Move items into a plan (and
`decisions.md`) once agreed; delete them once done.

## Open questions

| Question | Needed for |
|---|---|
| Output of `proton-drive --help` on the server | Off-site backups |
| Does Angel want the Home Assistant app on her phone? Which phone? | Her presence, welcome, alerts; Apple Home sharing |
| Lease: portable AC with window kit, retrofit smart lock, indoor camera | Bedroom AC, entry lock |
| Kitchen pendant: does a standard Hue bulb fit the shade? | Kitchen lighting |
| Utility closet floor size and nearest outlet | Litter-Robot 4 |
| Blind chains: continuous loop? bead size? (3 blinds) | Blind motors |
| LG C9 screen size (55" or 65") | Behind-TV strip length |
| Gaming PC: wired Ethernet port, wake-on-LAN support | "Gaming time" |
| Calendars: just Vonn's Google Calendar, or Angel's too? | Morning brief, reminders |
| Important email senders | Proton Mail alerts |
| Phone names in Home Assistant after installing the app | All notifications |
| Car and commute? | "Leave by" reminders with traffic |
| What should the morning brief include beyond calendar and weather? | Morning brief |

## Ideas

| Idea | Notes |
|---|---|
| **Server battery: set a charge limit** | The V3 is a tablet with its own battery, always plugged in. Batteries kept at 100% for months can swell. Check the BIOS/firmware for a charge limit (e.g. 80%). Its battery already rides out power cuts for the server itself. |
| **Small UPS for the gateway, SLZB-MR1 and network switch** | ~$70. With the V3's battery, Jarvis, Zigbee and the network then survive short power cuts; Home Assistant can announce the outage and log it. |
| **Jarvis HUD dashboard** | A custom Home Assistant dashboard styled as a heads-up display, for the kitchen tablet, phones and the Steam Frame. |
| **VR mode** | "Jarvis, VR mode": lights to a dim glow, robot vacuum held, notifications only for emergencies, AC to a cooler setting (VR gets warm). |
| **Duck media for phone calls** | The Z Fold's Home Assistant app reports call state: pause the TV and lower music when a call comes in. (iPhones don't report this.) |
| **Energy dashboard** | The energy-monitoring plugs plus the AC: see what the electric bill is made of. |
| **Storage** | `/mnt/storage` is nearly full; Jellyfin, Navidrome and a music library will need a second drive. The ROM library isn't backed up (rebuildable, but slow). |
| **Guest mode extras** | A guest dashboard and the guest Wi-Fi details on the kitchen tablet. |
| **Claude continuity** | Turn on memory in claude.ai, or a Claude Project with this repo's key files, so ordinary chats know the setup too. |
