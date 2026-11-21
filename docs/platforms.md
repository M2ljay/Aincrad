# Every platform

Home Assistant is the hub; every device and OS reaches it in its own native way.
Rule for anything new: it must be controllable from all of these, which in
practice means it must work in Home Assistant locally.

| Platform | Devices | House control | Talk to Jarvis | Claude |
|---|---|---|---|---|
| **Android** | Galaxy Z Fold 8 | Home Assistant app (widgets, cover screen, notifications, presence) | Side key (HA set as digital assistant) | Claude app |
| **iOS** | iPhone Air | Home Assistant app; **Apple Home + Siri** via HomeKit Bridge | Action Button / "Hey Siri, Jarvis" | Claude app |
| **macOS** | any Mac | Home Assistant macOS app (menu bar, notifications); Apple Home | Assist in the app; Siri | Claude desktop app |
| **Windows** | Gaming PC, ROG Flow Z13 | Home Assistant in the browser (install as an app); **HASS.Agent** gives the house the PC's status and commands | Assist in the browser | Claude desktop app |
| **Linux** | the server, any Linux desktop | Browser (install as an app); **go-hass-agent** for desktops, same role as HASS.Agent | Assist in the browser | claude.ai; Claude Code in the terminal |
| **SteamOS** | Steam Frame | Browser over Tailscale HTTPS | Assist in the browser (headset mic) | claude.ai |
| **Voice** | Voice PE speakers | | "Hey Jarvis" | |

Away from home, everything goes through Tailscale (apps available for all of the above).

## Native ecosystems as extra doors

- **Apple Home (iPhone, Mac, Watch, Siri):** the built-in **HomeKit Bridge**
  integration shares chosen Home Assistant devices with Apple Home, locally.
  Exclude locks and anything security-related (those stay behind
  `request_unlock`).
- **Google Home (Fold, Google TV):** a Matter bridge (the community
  "Home Assistant Matter Hub") can present Home Assistant devices to Google
  Home over Matter. Optional; the HA app already covers the Fold.
- **Matter devices** paired to Home Assistant can also be shared with Apple or
  Google Home directly (multi-admin).

## Choosing devices with this in mind

Preferred, in order: Zigbee (via the SLZB-MR1), Matter over Thread (via its
second radio), local Wi-Fi with a Home Assistant integration (ESPHome, WLED,
Midea, Shelly). Avoid cloud-only devices: they break the "works everywhere,
even offline" rule.
