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
| 11am (adjustable in Helpers) | Curtain and blinds open: part-way, then fully ten minutes later, even if someone's still asleep |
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
- **Aqara FP1E** presence sensor ($55): mount it high on the wall aimed at the
  bed and desk, not the floor, so the cat isn't counted as a person.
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
| **Wake-up light** | 20 min before the Z Fold's alarm: lamps fade from 1% to 70%, then the blinds open |
| **Good morning** (voice or long-press) | Sleep mode off, morning brief spoken in the room you're in; bedroom window opens if it's after 11am |
| **Daylight** | 11am: bedroom curtain and blinds open gently |
| **Desk** | Z13 in use: bias light on; off when it sleeps |
| **Closet** | Light on when you step in (dim if it's during sleep), off after a minute |
| **Failsafe** | If sleep mode is still on at 2pm, it ends and the brief arrives |

## Budget

| | ~Cost |
|---|---|
| Lighting (floor lamp, bulbs, strips, closet kit) | $205 |
| Darkness/daylight (blackout curtain + motor, blind motor) | $130-170 |
| Purifier + air-quality sensor | $240 |
| Speaker, presence, motion, buttons | $165 |
| **Subtotal without cooling** | **~$740-780** |
| Heating/cooling | ~$325-425 (portable AC with heat + IR blaster) |
