# Living room and dining (draft)

Open plan with the kitchen, about 25'x18'. LG C9 OLED on a pole stand, the
main gaming PC (Windows, Steam Big Picture) connected to it, Quest 3, the AT&T
gateway on the TV stand (the server will sit beside it). Frigidaire
through-the-wall AC. Two sets of floor-length vertical blinds with bead chains:
the large side window and the balcony door. A flush ceiling light over the
dining table; the switch by the TV controls a wall outlet. Green shag rug. A cat
is coming soon.

**Status:** draft. Open decisions: sound system direction, litter box location,
which switch runs the dining light.

## Network (the gateway is right here)

The server, the SLZB-MR1, the TV and the PC all sit next to the gateway, so
everything important can be wired:

| Gateway port | Device |
|---|---|
| 1 | Server (USB-C Ethernet adapter) |
| 2 | SLZB-MR1 coordinator (powered by USB-C; the gateway has no PoE) |
| 3 | LG C9 (wired makes "TV on" over the network reliable) |
| 4 | Gaming PC (wired makes wake-on-LAN work) |

That fills all four ports. Add an **8-port gigabit switch** (~$25) so the sound
system and future devices have room.

## TV and PC

- **LG C9:** Home Assistant's LG webOS integration controls it locally: power,
  volume, inputs, apps. Turn on "Mobile TV On" in the TV's settings so it can be
  switched on over the network.
- **Gaming PC:** HASS.Agent (Windows) for status and commands; wake-on-LAN
  (enable in BIOS and the network adapter) so Jarvis can start it.
- **"Jarvis, gaming time":** PC wakes, TV on and switched to the PC's input,
  lights to the gaming scene, AC to your gaming temperature, blinds tilt
  against glare. "Movie time" does the same for the TV's own apps.

## Lighting

Daylight from two big windows, but only one ceiling light (dining).

| Item | Role |
|---|---|
| Behind-TV light: WLED strip on an ESP32 controller, with **HyperHDR** on the gaming PC capturing the screen | Lighting that follows the picture for everything from the PC. Also music-reactive (LedFx) once the sound system exists. Same system as the bedroom monitor light. |
| 2 floor lamps (one by the couch, one corner uplight) with Hue colour bulbs | Main evening light for the living area |
| Hue colour bulb in the dining ceiling fixture + Lutron Aurora on its switch | Dining light, always powered, dimmable from the wall |
| Lamp in the switched outlet by the TV, Hue bulb, Aurora or a guard on that switch | So the outlet switch can't cut power to a smart bulb |

The behind-TV sync covers the PC (the only source). The TV's own apps (Netflix
etc.) wouldn't sync; if that matters, a Hue Sync Box + Hue Bridge is the
add-on later.

## Windows and climate

- Bead-chain motors on both vertical blinds (chains confirmed). Tilt against
  glare on the OLED during the day, closed at goodnight.
- Frigidaire AC through a Broadlink RM4 Mini IR blaster (one-way control; the
  Apollo AIR-1 in this room gives the real temperature). Pre-cool before you
  get home; off when everyone leaves.
- Contact sensor on the balcony door.

## Cat (arriving soon)

| Item | Role |
|---|---|
| **Aqara Pet Feeder C1** (Zigbee) | Scheduled meals, "Jarvis, has the cat been fed?", alert if the hopper is low or a meal is missed. Local. |
| Water fountain on a smart plug + leak sensor under it | Fountain runtime and filter reminders; catches spills |
| Litter box: vibration sensor on it + AIR-1 nearby | Logs visits, reminds you to scoop after a set number, flags odour (VOC). Self-cleaning boxes are mostly cloud-only, so not the default. |
| Purifier near the litter box: IKEA STARKVIND (Zigbee) | Second purifier for this big space; auto mode follows PM2.5 |
| Optional indoor camera with local RTSP (e.g. Reolink) | Check on the cat from any device; never pointed outside your own space |
| Presence sensors mounted high; motion-based night lights dim | So the cat doesn't trigger "someone's home" or bright lights |

Robot vacuum: the shag rug will tangle most robots. Either a model that can
detect and skip rugs, or a lower-pile rug.

## Sound system (decision pending)

Goal: start in the living room, expand to every room for as long as this
setup lives, controllable from every OS.

**Recommended: an open system around Music Assistant.**
- **Music Assistant** (free, runs in Docker on the server) is the brain: it
  plays Spotify, Apple Music, YouTube Music, Tidal, Qobuz, local files and a
  future Navidrome library to any mix of speakers, groups rooms, and lets music
  follow you from room to room using the presence sensors. Controlled from Home
  Assistant on every OS, and by voice.
- **Living room:** an AV receiver with eARC from the C9 (e.g. Denon AVR-X1800H
  or X2800H: Dolby Atmos, room correction, AirPlay 2, local Home Assistant
  integration). Start with a pair of bookshelf speakers (2.0), then add a
  centre, subwoofer, surrounds and Atmos speakers over time. On stands, no wall
  mounting.
- **Other rooms later:** WiiM streamers/amps (AirPlay 2, Chromecast, Spotify
  Connect, local integration) with speakers of your choice; the bedroom can
  start with the Voice PE's audio output into powered speakers.
- Why: mix any brands, upgrade one piece at a time, nothing cloud-dependent,
  hi-fi quality, and it moves with you.

**Alternative: Sonos.** Arc Ultra soundbar, then Sub and surrounds, then a
speaker per room. Very polished and simple, works locally with Home Assistant
and AirPlay 2, but locks you to one brand, costs more per room, and its own
app has had a rocky history. Music Assistant can still drive it.
