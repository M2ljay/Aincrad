# Bedroom

15'x11', one window with vertical blinds, walk-in closet (ceiling light on a
wall switch), no ceiling light in the room itself, no heating or cooling of its
own. Desk under the window with the ROG Flow Z13 (secondary PC) and a stand-in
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

## Darkness

Vertical blinds leak light at the edges and between slats. For real dark:
- **Blackout static-cling film or suction-cup blackout shade** on the glass:
  no adhesive residue, comes off when you move. ~$20.
- **Bead-chain motor** on the blinds' tilt chain (~$50) so they close at
  goodnight and open after the wake-up light.
- With the room this dark, the **wake-up light is the lamps**, fading up from
  1% to 70% over 20 minutes before the Z Fold's alarm, then the blinds open.

## Cooling

The apartment runs warm all year, so the bedroom needs cooling only; no heater.
The window decides the unit. **Needed: does it slide sideways, open up/down,
or crank out? And its width.**

| Option | Notes | ~Cost |
|---|---|---|
| **U-shaped inverter window AC** (e.g. Midea U) | The quietest window type: the window closes into the U and the compressor stays outside, which matters for sleep. Needs an up/down window. Midea units integrate with Home Assistant locally. Lease check: most allow window units, some require approval. | $350-450 |
| **Portable AC** with a window hose kit | Fits sliding windows. Louder (compressor in the room); pick a dual-hose inverter model for efficiency. Needs HA support or an IR remote. | $350-500 |
| **Fan only** (interim) | A fan on a smart plug, run with the living-room AC to pull cool air in. Costs almost nothing; enough on mild nights. | $40 |

Start with the fan; add the AC once the window type is confirmed.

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
| **Good morning** (voice or long-press) | Sleep mode off, blinds open, morning brief spoken in the room you're in |
| **Desk** | Z13 in use: bias light on; off when it sleeps |
| **Closet** | Light on when you step in (dim if it's during sleep), off after a minute |
| **Failsafe** | If sleep mode is still on at 2pm, it ends and the brief arrives |

## Budget

| | ~Cost |
|---|---|
| Lighting (floor lamp, bulbs, strips, closet kit) | $205 |
| Darkness (blackout film, blind motor) | $70 |
| Purifier + air-quality sensor | $240 |
| Speaker, presence, motion, buttons | $165 |
| **Subtotal without heating/cooling** | **~$680** |
| Cooling | $40 (fan) to $450-500 (AC) |
