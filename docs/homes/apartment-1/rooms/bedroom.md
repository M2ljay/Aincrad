# Bedroom

15'x11', one window with vertical blinds, walk-in closet (ceiling light on a
wall switch), no ceiling light in the room itself, no heating or cooling of its
own. Natural light wanted from 11am onward. Desk under the window with the ROG Flow Z13 (secondary PC) and a stand-in
monitor; a basic temporary TV. Bedtime around 4am; prefers it dark. A cat is
planned.

## Lighting (no ceiling light, so it's built from plug-in pieces)

| Item | Role | ~Cost |
|---|---|---|
| Torchiere floor lamp (uplight) + smart bulb | Main room light: bounces off the ceiling, replaces the missing fixture | $60 |
| Smart bulb for the existing bedside lamp + a second bedside lamp | Reading, wake-up light | $40 |
| Zigbee LED strip behind the headboard / along the bed frame | Warm, low ambient light for winding down | $30 |
| Short strip under the bed (same controller or a second one) | Night path: 3% amber when you get up while asleep | $15 |
| Bias light strip behind the monitor | Eases eye strain; follows the PC on/off | $20 |
| Closet: smart bulb + motion sensor + switch guard | Light on as you step in. The guard (or a Zigbee button mounted over the switch) keeps the wall switch on so the bulb always has power | $40 |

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

## Heating and cooling

The apartment runs warm all year, so cooling is what matters; a unit that also
heats covers the odd cold spell.
The window is a **horizontal slider** (both sashes slide, a screen on one
side), which rules out the U-shaped window units (they need up/down windows).

| Option | Notes | ~Cost |
|---|---|---|
| **Portable AC with heat** (standing unit, single hose) | Chosen for budget. Heats and cools; stands beside the desk with its hose to the window (sliding-window kits are usually included). Size by the **SACC** rating, about 5,500-7,000 BTU for this room (the bigger "ASHRAE" number on the box overstates it). Prefer a heat-pump heat mode over a plain heater, and either an IR remote (IR blaster, $25) or a Midea model, which Home Assistant controls locally. Noise: 50-55 dB, so the routine cools the room before bed and runs it on low/sleep through the night. | $300-400 + $25 IR blaster |
| **Slider/casement window AC** (tall, narrow unit made for sideways-sliding windows) | Quieter and more efficient (compressor outside), but cooling only and pricier. Compressor outside, so quieter and more efficient than a portable. Fits in the sash opening on the side without the screen (or take the screen out while it's in). Leaves most of the glass clear for daylight. Controlled by an IR blaster in the bedroom, or Wi-Fi if the model has local HA support. The blackout curtain needs to clear its front so it isn't blowing into the fabric. Lease check for window units. | $400-500 + $25 IR blaster |
| **Portable AC** (dual-hose inverter) with a sliding-window kit | Fits too. Louder (compressor in the room) and takes floor space by the window, which competes with the desk. | $350-550 |
| **Fan only** (interim) | A fan on a smart plug, run with the living-room AC. | $40 |

Measure before buying: the sash opening's **height** and the **width** it can
open to. Casement/slider units typically need about 15" of width and 21-24" of
height.

**Routine:** about an hour before your usual bedtime, if the bedroom is above
your sleep temperature, Jarvis starts cooling it, so it's ready when you
are; cooling holds through sleep mode and eases off after good morning if
you've left the room. Sleep temperature is a helper you can set any time.
Blinds tilt closed on hot sunny afternoons.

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
- **Aqara FP2** presence sensor: zones for bed and desk; mount it high on the
  wall, not aimed at the floor, so the cat isn't counted as a person.
- A small motion sensor low by the bed for the night path ($20). The cat will
  sometimes trigger it; at 3% amber that's harmless.
- Two Zigbee buttons, one per side of the bed ($30): single press
  lights, double press goodnight, long press good morning.

## The Flow Z13 and the screens

- **HASS.Agent** (free, Windows) on the Z13: Home Assistant sees when it's in use
  and can lock it, sleep it or turn the monitor off; goodnight puts it to sleep.
  (It can't be woken remotely over Wi-Fi; laptops don't support that reliably.)
- When you upgrade: pick a TV with a local Home Assistant integration (LG
  webOS, Sony/Google TV, Samsung Tizen) so Jarvis can control it without IR.
  The monitor needs nothing special.

## Routines

| Routine | What happens |
|---|---|
| **Goodnight** (voice or double-press) | Sleep mode on, lights off, blinds closed, Z13 to sleep, purifier quiet, Jarvis silent except emergencies |
| **Night path** | Sleep mode + movement by the bed: under-bed strip at 3% amber for 2 minutes |
| **Wake-up light** | 20 min before an alarm (the house alarm, set from any device or by voice, or the Z Fold's own): lamps fade from 1% to 70%; the window opens if it's after 11am |
| **Good morning** (voice or long-press) | Sleep mode off, morning brief spoken in the room you're in; bedroom window opens if it's after 11am |
| **Daylight** | 11am: bedroom curtain and blinds open gently |
| **Desk** | Z13 in use: bias light on; off when it sleeps |
| **Closet** | Light on when you step in (dim if it's during sleep), off after a minute |
| **Failsafe** | If sleep mode is still on at 2pm, it ends and the brief arrives |

## Shopping list

Revised for: the SLZB-MR1 (Zigbee + Thread), a tech-loving household, and
control from every OS (see [platforms.md](../../../platforms.md)). Everything is
local: Zigbee, Matter, or Wi-Fi with a local Home Assistant integration.

| # | Qty | Device | Role | ~Price |
|---|---|---|---|---|
| **Voice and presence** |||||
| 1 | 1 | Home Assistant Voice Preview Edition | Jarvis on the nightstand; its 3.5 mm output can feed a better speaker later | $59 |
| 2 | 1 | **Aqara FP2** presence sensor (Wi-Fi, multi-zone) *(was FP1E)* | Separate zones for bed and desk: Jarvis knows you sat down at the Z13 vs got into bed, and can count people. Native in Apple Home too. Mount high (cat). | $80 |
| 3 | 2 | Third Reality Zigbee motion sensor | Night path by the bed; walk-in closet | $30 |
| 4 | 2 | Aqara Wireless Mini Switch | Bedside: press = lights, double = goodnight, hold = good morning | $30 |
| 5 | 1 | **Aqara Cube T1 Pro** *(new, optional)* | On the nightstand or desk: rotate to dim, flip for scenes, shake for "goodnight" | $50 |
| **Lighting** |||||
| 6 | 1 | Torchiere (uplight) floor lamp, E26 | Main room light | $50 |
| 7 | 1 | Bedside lamp, E26 | Second side of the bed | $25 |
| 8 | 3 | **Philips Hue White and Color Ambiance** bulbs *(was White Ambiance)* | Full colour for scenes and gaming, still warm white for sleep; Zigbee, no Hue Bridge needed | $105 |
| 9 | 2 | **ESP32 LED controller with WLED** (Gledopto or Athom, pre-flashed) + addressable strips *(was 3 Zigbee controllers)* | One controller runs headboard + under-bed as separate segments (glow and 3% night path); the second does the monitor with per-LED effects and screen sync from the PC (HyperHDR/LedFx). Local Wi-Fi, native HA integration, apps and web UI on every OS | $90 |
| 10 | 1 | Innr Zigbee white bulb | Closet fixture | $12 |
| 11 | 1 | Lutron Aurora | Clips over the closet switch: keeps the bulb powered, works as a dimmer | $40 |
| **Window** |||||
| 12 | 1 | Aqara Curtain Driver E1, rod version (Zigbee) | Blackout curtain: dark till 11am | $75 |
| 13 | 1 | Blackout curtain pair + tension rod or no-drill brackets | | $40 |
| 14 | 1 | Zigbee bead-chain blind motor (Zemismart/Moes; match bead size) | Tilts the vertical blinds | $45 |
| **Air and climate** |||||
| 15 | 1 | **Midea portable AC with heat pump and Wi-Fi**, ~6,000 BTU SACC *(was "any, with IR")* | Controlled locally by Home Assistant with real two-way status (it reports what it's actually doing; IR is one-way guesswork) | $380 |
| 16 | 1 | **Apollo AIR-1** air-quality sensor (ESPHome) *(was VINDSTYRKA)* | Adds **CO2**: two people asleep with the door shut can push it high enough to affect sleep; Jarvis suggests airing the room. Also PM2.5, VOC, NOx, temperature, humidity, pressure | $100 |
| 17 | 1 | IKEA STARKVIND purifier (Zigbee) | HEPA + carbon, auto mode follows PM2.5 | $230 |
| 18 | 1 | Broadlink RM4 Mini | Now just for the TV (the AC no longer needs it); skip if the next TV has a local integration | $25 |
| **Power and PC** |||||
| 19 | 1 | Third Reality Zigbee smart plug (energy monitoring) | TV power; strengthens the Zigbee mesh | $15 |
| 20 | - | HASS.Agent (Windows, on the Flow Z13) | PC status, sleep at goodnight, desk scene when the FP2 sees you at the desk | $0 |
| | | | **Total** (with the Cube) | **~$1,480** |

**Changed from the first list, and why:** FP2 for zones and Apple Home; colour
bulbs and WLED for a tech-lover's lighting (screen sync, effects) with fewer
controllers; Midea Wi-Fi AC for two-way local control instead of IR; Apollo
AIR-1 for CO2, which matters most in a bedroom; Cube as a tactile control.

**Unchanged and why:** the Zigbee motors, switches and sensors are still the
best choice and work from every OS through Home Assistant. Nothing here needs
Thread yet; when a Thread-only device is worth having, the MR1 is ready.

**Budget version (~$1,270):** FP1E instead of FP2, white-ambiance bulbs,
VINDSTYRKA instead of AIR-1, no Cube, any portable AC with the IR blaster.

**Buying order:** voice, presence, buttons and bulbs first; then window; then
air and climate; Cube and WLED whenever it's fun.

**IKEA note:** check the STARKVIND box says Zigbee (IKEA is moving to Thread).

## Budget

| | ~Cost |
|---|---|
| Lighting (lamps, colour bulbs, WLED, closet kit) | $322 |
| Window (curtain + motor, blind motor) | $160 |
| Air and climate (Midea AC, AIR-1, purifier, IR blaster) | $735 |
| Voice, presence, motion, buttons, Cube | $249 |
| Smart plug | $15 |
| **Total** | **~$1,480** (budget version ~$1,270) |
