# Bedroom

15'x11', one window with vertical blinds, walk-in closet (ceiling dome light
on a wall switch), no ceiling light in the room itself, no heating or cooling
of its own. Natural light wanted from 11am onward. Bedtime around 4am; prefers
it dark. A cat is planned.

## Layout

- **Bed** on the left wall; **dresser** on the far wall; **desk** under the
  window on the right wall; the **walk-in closet** door beside the desk.
- Jacks: two old RJ11 phone jacks (phone only) and one coax jack in the corner.
- **Door kept closed** (Angel's cat allergy), with the fan inside the bedroom.
  A contact sensor on the bedroom door, labelled `interior` in Home Assistant
  so it never sets off the security alerts.
- **Furniture is temporary.** The current wood bed, dresser and nightstand
  will be replaced, so lights mounted on furniture use removable mounts;
  anything placed on walls or at outlets stays put.

**Replacement furniture criteria:**
- Bed: either ~10 cm+ clearance underneath for a robot vacuum, or closed to
  the floor; a small gap behind the headboard for the strip.
- Nightstands: space at the back for cables (chargers, lamp, the Zigbee
  goodnight button).
- Dresser: open at the back. It no longer needs to hold a TV.

## Lighting (no ceiling light, so it's built from plug-in pieces)

| Item | Role | ~Cost |
|---|---|---|
| Torchiere floor lamp (uplight) + smart bulb | Main room light: bounces off the ceiling, replaces the missing fixture. In the far corner between the bed and the dresser (outlet on that wall) | $60 |
| Smart bulb for the existing bedside lamp + a second bedside lamp | Reading, wake-up light | $40 |
| LED strip behind the headboard (removable mounts) | Warm, low ambient light for winding down; red light in On Air mode (backlog) | $30 |
| Short strip under the bed's side rail (same controller) | Night path: 3% amber when you get up while asleep | $15 |
| Bias light strip behind the desk OLED | Eases eye strain; follows the PC on/off | $20 |
| Desk lamp (the straw-hat lamp): smart bulb, optional | Desk task light, part of desk scenes | $35 |
| Closet (Spider-Man themed): white smart bulb in the existing ceiling dome + motion sensor inside the door frame + Lutron Aurora on the switch | Working light as you step in (dim warm white during sleep mode); the Aurora keeps the wall switch on so the bulb always has power | $55 |
| Closet accent: short WLED strip under the top shelf | Red/blue Spider-Man flash on entry, then a soft red glow or off (`closet_accent_glow` helper) | $30 |

All bulbs and strips Zigbee and tunable white or colour (IKEA TRADFRI, Innr,
Philips Hue bulbs work without the Hue bridge; Gledopto controllers for strips).

**Scenes:** Relax (warm, low), Desk (bias light + floor lamp), Film (strip only),
Wind-down (everything fading warmer and dimmer), Night path, Wake-up.

## Darkness and daylight

Dark from bedtime (~4am) until **11am at the earliest**, then daylight comes in
(your girlfriend likes the natural light). So no permanent blackout film;
instead, two layers that open and close on their own:

- **Blackout curtain on a tension rod** in front of the window (inside the
  recess if it's deep enough in front of the blinds, otherwise on no-drill
  brackets above it), with a **curtain motor** that clips onto the rod
  (Zigbee, or a Bluetooth one like SwitchBot Curtain, which the server's
  Bluetooth can control directly). ~$80-120 with curtain and rod.
- **Bead-chain motor** on the existing blinds' tilt chain (~$50) for daytime
  privacy and glare.

| When | What happens |
|---|---|
| Goodnight | Curtain closes, blinds tilt shut: properly dark |
| Alarm before 11am | Wake-up light: lamps fade up over 20 minutes; window stays covered |
| 11am (adjustable: `bedroom_daylight_time` in `bedroom.yaml`) | Curtain and blinds open: part-way, then fully ten minutes later, even if someone's still asleep |
| "Good morning" after 11am | Everything opens straight away |
| "Jarvis, open the blinds" | Always works, whatever the time |

## Cooling

The apartment runs warm all year. The bedroom has no AC of its own: the
window is off-limits for a unit or hose. The original plan was a **floor fan
in the bedroom doorway**, on a Zigbee smart plug, carrying the living-room
AC's cool air in. **Open issue:** the door now stays closed (Angel's cat
allergy) with the fan inside the room, so the living-room AC's air no longer
reaches it; how to cool the bedroom is an open question in the backlog. No automated heating (the building heats; see the apartment plan).

- Choose a fan with a mechanical (or memory) switch, so it starts whenever its
  plug turns on.
- **Pre-cool before bed** (`bedroom_precool` in `bedroom.yaml`): at the
  pre-cool time (3am, an hour before the usual bedtime), if the bedroom is
  above your sleep temperature, the living-room AC switches to cool at that
  temperature and the doorway fan starts. The fan runs through sleep mode and
  goes off 30 minutes after good morning once you've left the bedroom; the
  living-room AC is left as it is.
- Blinds tilt closed on hot sunny afternoons.

## Air purifier (cat-ready)

- **IKEA STARKVIND** (Zigbee, ~$200): HEPA + carbon filter, sized for a room
  this size, built-in air-quality sensor, controlled locally through
  Zigbee2MQTT. Auto mode runs quietly overnight and speeds up for dander or
  dust. Add the carbon pre-filter once the cat arrives.
- **IKEA VINDSTYRKA** (Zigbee, ~$40): PM2.5, VOC, temperature and humidity in
  one sensor; doubles as the room's thermometer (label it `indoor` for the
  heat log).
- The living room needs a larger purifier (planned with that room).

## Presence, voice and controls

- Voice speaker on the nightstand ($59).
- **Aqara FP2** presence sensor: high in the corner above the closet door,
  covering the bed and the desk (zones for each); aimed at people, not the
  floor, so the cat isn't counted as a person.
- A small motion sensor low by the bed for the night path ($20). The cat will
  sometimes trigger it; at 3% amber that's harmless.
- Two Zigbee buttons, one per side of the bed ($30): single press
  lights, double press goodnight, long press good morning.

## Desk, screens and PC

The desk is used more than a bedroom TV would be, so **the separate TV goes**;
the main desk screen doubles as the bedroom TV.

**Desk:** Veken electric standing desk, 47.2 x 23.6 in (120 x 60 cm),
28.3-46.5 in high, 176 lb (80 kg) max load, two-piece top. Screens plus arms
(~20-25 kg) are well within. Before buying arms: measure the top's thickness,
keep clamps clear of the seam, and leave ~50 cm of cable slack for the height
range.

**Screens:**
- **Main: LG 42" OLED TV as a monitor** on a heavy-duty clamp arm at the desk's
  back edge. It swivels toward the bed for viewing in bed (the TV's own apps),
  and Home Assistant controls it through the same LG webOS integration as the
  living-room C9. Fallback: a 32" main screen if the 42" feels too close.
- **Side: the existing Sceptre 24" IPS 180 Hz (E248B-FPT168)**, vertical on
  its own arm, for chat and Discord, which keeps static content off the OLED.
- **Refresh target: 120 Hz everywhere.** OLED at 4K 120 Hz with VRR; the
  Sceptre set to 120 Hz; games at 1440p with FSR, aiming for ~120 fps.

**PC: ROG Flow Z13 (2025, Ryzen AI Max+ 395)** on its kickstand at the desk.

| Port | To |
|---|---|
| DC IN | Its own 240 W charger, permanently at the desk |
| HDMI 2.1 | LG 42" OLED (Ultra High Speed HDMI cable) |
| USB4 #1 | Anker Nano 13-in-1 dock (A83C3): peripherals, audio, Ethernet |
| USB4 #2 | Sceptre, via a USB-C to DisplayPort cable |

No dock upgrade needed.

- **HASS.Agent** (free, Windows) on the Z13: Home Assistant sees when it's in
  use and can lock it, sleep it or turn the screens off; goodnight puts it to
  sleep. (It can't be woken remotely over Wi-Fi; laptops don't support that
  reliably.)

**Desk hardware (not in the smart-home totals):** LG 42" OLED TV, two clamp
arms (heavy-duty for the OLED), an Ultra High Speed HDMI 2.1 cable, a USB-C to
DisplayPort cable.

## Desk audio

- **Current speakers:** Logitech Z407 (on Bluetooth), to be retired or moved
  once the new system is in.
- **New: WiiM Amp** (standard, not the Pro, which lacks AirPlay; AirPlay 2;
  60 W/ch into 8 ohms, 120 W/ch into 4 ohms; subwoofer output) with **ELAC
  Debut 3.0 DB63** passive speakers, on desk stands or pads, angled to the ears.
  2.0 for now; a sub on the WiiM's sub out is optional later.
- **Signal path:** Z13 -> USB-to-optical converter -> WiiM optical in (the
  line-in stays free). Windows volume at 100%; volume controlled through the
  WiiM / Home Assistant. Auto-sense on for optical.
- **Jarvis speaks here even with the Z13 off**, through the official local
  WiiM integration (Home Assistant 2026.4+). A "Jarvis speaks" script saves the
  current input, speaks, then switches back to optical (the WiiM doesn't
  return from a Wi-Fi source by itself). It also joins Music Assistant like any
  other speaker.
- **Twitch:** OBS captures the Z13's audio before the converter, so Jarvis
  never reaches the stream and the amp's latency doesn't matter to it. Use
  headphones or OBS noise suppression when live.
- Fits the music decision: AirPlay 2 + Google Cast, and Music Assistant drives
  the WiiM like any other speaker.
- **Mark II:** KEF LS50 Meta on the same WiiM Amp; the DB63s then become the
  starter bookshelf pair for the living-room receiver (the sound system's
  first stage), not a second WiiM.

## Sharingan rug

The round red-and-black Sharingan rug moves here, in front of the desk and
Twitch setup, with a clear chair mat on top if the chair has castors.

## Game streaming and the bedroom network

- **Heavy games stream from the living-room gaming PC** (RX 9070 XT):
  **Sunshine** on the PC as host, **Moonlight** on the Flow, up to 4K 120 HDR.
  Steam Link is the simpler alternative.
- **Odin 2 Portal** streams from the gaming PC in bed, also with Moonlight.
- The gaming PC serves one stream at a time (bedroom or Steam Frame).

**Network plan:**
1. Once the gaming PC is wired to the switch, **test over Wi-Fi first**:
   Moonlight's statistics overlay shows bitrate, latency and dropped frames.
2. If it struggles, the preferred fix is a **MoCA 2.5 adapter pair over the
   coax**: the bedroom coax jack feeds a Wi-Fi 7 access point and the Flow's
   dock; the living-room coax connects to the switch. Buy with easy returns
   and check the link lights first.
3. Fallback: a flat Ethernet cable run from the living-room switch.

(A fuller network upgrade is in the backlog, only if needed.)

## Open questions

- Window recess depth: curtain rod inside the recess, or brackets above?
- The closet dome's bulb base.
- Cooling with the door closed: the living-room AC's air no longer reaches
  the bedroom (see the backlog).
- Does Angel use the bedroom TV? (It's being replaced by the swivelling desk OLED.)
- Is there a coax jack near the living-room TV stand (for MoCA)?

## Routines

| Routine | What happens |
|---|---|
| **Goodnight** (voice or double-press) | Sleep mode on, lights off, blinds closed, Z13 to sleep, purifier quiet, Jarvis silent except emergencies |
| **Night path** | Sleep mode + movement by the bed: under-bed strip at 3% amber for 2 minutes |
| **Wake-up light** | 20 min before an alarm (the house alarm, set from any device or by voice, or the Z Fold's own): lamps fade from 1% to 70%; the window opens if it's after 11am |
| **Good morning** (voice or long-press) | Sleep mode off, morning brief spoken in the room you're in; bedroom window opens if it's after 11am |
| **Daylight** | 11am: bedroom curtain and blinds open gently |
| **Desk** | Z13 in use: bias light on; off when it sleeps |
| **Bed viewing** | The desk OLED swivels toward the bed; Jarvis controls it through LG webOS (no separate TV) |
| **Closet** | White light as you step in plus the strip's red/blue Spider-Man flash, then a soft glow or off (dim warm white only during sleep); off after a minute |
| **Failsafe** | If sleep mode is still on at 2pm, it ends and the brief arrives |

## Shopping list

Revised for: the SLZB-MR1 (Zigbee + Thread), a tech-loving household, and
control from every OS (see [platforms.md](../../../platforms.md)). Everything is
local: Zigbee, Matter, or Wi-Fi with a local Home Assistant integration.

| # | Qty | Device | Role | ~Price |
|---|---|---|---|---|
| **Voice and presence** |||||
| 1 | 1 | Home Assistant Voice Preview Edition | Jarvis on the nightstand, for voice; bedroom music goes through the desk WiiM Amp, not the Voice PE's 3.5 mm output | $59 |
| 2 | 1 | **Aqara FP2** presence sensor (Wi-Fi, multi-zone) *(was FP1E)* | Separate zones for bed and desk: Jarvis knows you sat down at the Z13 vs got into bed, and can count people. Native in Apple Home too. Mount high (cat). | $80 |
| 3 | 2 | Third Reality Zigbee motion sensor | Night path by the bed; walk-in closet | $30 |
| 4 | 2 | Aqara Wireless Mini Switch | Bedside: press = lights, double = goodnight, hold = good morning | $30 |
| 5 | 1 | **Aqara Cube T1 Pro** *(new, optional)* | On the nightstand or desk: rotate to dim, flip for scenes, shake for "goodnight" | $50 |
| **Lighting** |||||
| 6 | 1 | Torchiere (uplight) floor lamp, E26 | Main room light | $50 |
| 7 | 1 | Bedside lamp, E26 | Second side of the bed | $25 |
| 8 | 3 | **Philips Hue White and Color Ambiance** bulbs *(was White Ambiance)* | Full colour for scenes and gaming, still warm white for sleep; Zigbee, no Hue Bridge needed | $105 |
| 9 | 2 | **ESP32 LED controller with WLED** (Gledopto or Athom, pre-flashed) + addressable strips *(was 3 Zigbee controllers)* | One controller runs headboard + under-bed as separate segments (glow and 3% night path); the second does the monitor with per-LED effects and screen sync from the PC (HyperHDR/LedFx). Local Wi-Fi, native HA integration, apps and web UI on every OS | $90 |
| 10 | 1 | Innr Zigbee white bulb (check the dome's bulb base) | Closet working light | $12 |
| 10a | 1 | Small WLED controller + short addressable strip, under the closet's top shelf | Spider-Man accent: red/blue on entry, then soft glow or off | $30 |
| 10b | 1 | Philips Hue White and Color Ambiance bulb (optional) | The straw-hat desk lamp | $35 |
| 11 | 1 | Lutron Aurora | Clips over the closet switch: keeps the bulb powered, works as a dimmer | $40 |
| **Window** |||||
| 12 | 1 | Aqara Curtain Driver E1, rod version (Zigbee) | Blackout curtain: dark till 11am | $75 |
| 13 | 1 | Blackout curtain pair + tension rod or no-drill brackets | | $40 |
| 14 | 1 | Zigbee bead-chain blind motor (Zemismart/Moes; match bead size) | Tilts the vertical blinds | $45 |
| **Air and climate** |||||
| 15 | 1 | Floor fan (mechanical or memory switch) + Third Reality Zigbee smart plug *(replaces the portable AC: the window is off-limits)* | In the bedroom doorway: carries the living-room AC's air in; pre-cool before bed | $50 |
| 16 | 1 | **Apollo AIR-1** air-quality sensor (ESPHome) *(was VINDSTYRKA)* | Adds **CO2**: two people asleep with the door shut can push it high enough to affect sleep; Jarvis suggests airing the room. Also PM2.5, VOC, NOx, temperature, humidity, pressure | $100 |
| 17 | 1 | IKEA STARKVIND purifier (Zigbee) | HEPA + carbon, auto mode follows PM2.5 | $230 |
| **Power and PC** |||||
| 18 | 1 | Aqara door/window sensor | Bedroom door (kept closed for the cat allergy); labelled `interior` | $15 |
| 19 | 1 | Third Reality Zigbee smart plug (energy monitoring) | Desk power: shows when the desk setup is in use; strengthens the Zigbee mesh | $15 |
| 20 | - | HASS.Agent (Windows, on the Flow Z13) | PC status, sleep at goodnight, desk scene when the FP2 sees you at the desk | $0 |
| 21 | - | LG webOS integration (built in) | Controls the desk OLED, as with the C9 | $0 |
| | | | **Total** (with the Cube and desk-lamp bulb) | **~$1,205** |

**Changed from the first list, and why:** FP2 for zones and Apple Home; colour
bulbs and WLED for a tech-lover's lighting (screen sync, effects) with fewer
controllers; a doorway fan instead of a bedroom AC (the window is off-limits); Apollo
AIR-1 for CO2, which matters most in a bedroom; Cube as a tactile control.

**Unchanged and why:** the Zigbee motors, switches and sensors are still the
best choice and work from every OS through Home Assistant. Nothing here needs
Thread yet; when a Thread-only device is worth having, the MR1 is ready.

**Budget version (~$965):** FP1E instead of FP2, white-ambiance bulbs,
VINDSTYRKA instead of AIR-1, no Cube, no desk-lamp bulb (the closet keeps its
accent strip).

**Buying order:** voice, presence, buttons and bulbs first; then window; then
air and climate; Cube and WLED whenever it's fun.

**IKEA note:** check the STARKVIND box says Zigbee (IKEA is moving to Thread).

## Budget

| | ~Cost |
|---|---|
| Lighting (lamps, colour bulbs, WLED, closet bulb + accent strip, desk-lamp bulb) | $387 |
| Window (curtain + motor, blind motor) | $160 |
| Air (doorway fan + plug, AIR-1, purifier) | $380 |
| Voice, presence, motion, buttons, Cube | $249 |
| Smart plug, bedroom door sensor | $30 |
| **Total** | **~$1,205** (budget version ~$965) |
