# Bathroom and laundry

Long vanity with one sink, a four-light vanity bar over a large mirror, tub
with shower curtain, toilet in a nook at the far end beside a hot-water
baseboard, and a GE stacked washer/dryer unit (top-load washer, electric dryer,
mechanical dials) between the vanity and the toilet. Ceiling exhaust fan. The
light and the fan are on separate switches. Inward-swinging door.

Confirmed: the vanity bar takes standard E26 bulbs, and the light switch is a
toggle (so the Lutron Aurora fits). **Music in the shower is a must.**

## Décor

The device plan is unchanged; this is the look.

- **Theme: Van Gogh x Samurai Champloo** ("ukiyo-e meets brushstrokes meets
  beats"). Van Gogh collected and painted after Japanese woodblock prints;
  Champloo mixes Edo Japan with hip-hop.
- **Shower curtain:** Hokusai's "The Great Wave" (fabric, with a clear liner).
- **Toilet-alcove back wall:** a pair: Hiroshige's "Sudden Shower over
  Shin-Ōhashi Bridge" beside Van Gogh's "Bridge in the Rain (after Hiroshige)".
- **Large wall beside the toilet:** an officially licensed Samurai Champloo
  poster, or Van Gogh's "Almond Blossoms". Optional: a framed Nujabes record
  sleeve.
- Optional: a magnetic wave-pattern panel on the dryer's visible side.
- **Palette:** indigo / Prussian blue, cream, ink black (suits the fixed cool
  finishes). Fixed metals stay chrome; added accessories matte black or
  bamboo. Replace the grey bath mat with a long indigo runner. No gold.
- **Humidity:** art framed behind glass or acrylic; bathroom-rated Command
  strips; no peel-and-stick wallpaper.
- The "Champloo" scene (below) is the soundtrack; the night light stays amber.

## Lighting

| Item | Role |
|---|---|
| 4 Philips Hue White Ambiance bulbs in the vanity bar (E26; colour isn't needed here) | Bright neutral light by day, warm in the evening |
| Lutron Aurora on the toggle light switch | Keeps the bulbs powered; turns into a dimmer |
| WLED strip in the toe-kick under the vanity | Night light: 5% amber for 3am trips, never the bright bar |
| Aqara P1 motion sensor + door contact sensor | Occupancy that holds while you're behind the shower curtain (door shut + motion = occupied until the door opens) |

## Shower and air

- **Temperature/humidity sensor:** the shower shows up as a humidity spike.
- **Exhaust fan:** hard-wired with its own switch, so a **SwitchBot Bot** in
  switch mode flips it: on when humidity passes 70%, off once it's back under
  60% for 10 minutes. Stops mould and steamed-up mirrors with no one
  remembering. (It's Bluetooth: the ESP32 Bluetooth proxy planned for the
  kitchen, or a second one, brings it in range of the server.)

## Shower music (a must)

Waterproof speakers that stream over Wi-Fi (and so can join the whole-home
system) are rare; most waterproof speakers are Bluetooth-only, which can't be
grouped or controlled by Home Assistant reliably. The standout:

- **Sonos Roam 2** (IP67 waterproof and dustproof, Wi-Fi + Bluetooth, AirPlay 2,
  Spotify Connect, charging stand). It sits on the tub ledge or vanity and
  survives splashes, steam and the odd drop. Music Assistant controls Sonos
  locally, so it joins the whole-home system like any other speaker. This is
  a deliberate single exception to "no Sonos": it's the right device for a
  wet room, not a commitment to the Sonos ecosystem.
- Sonos's app is used once on a phone for setup; after that everything runs
  through Music Assistant and Home Assistant from every OS.

**What it does:**
- **Services:** YouTube Music and Apple Music, both through Music Assistant;
  AirPlay from Apple devices and the Sonos app as fallbacks.
- **Music follows you into the shower:** when the shower starts (humidity spike
  with the bathroom occupied), whatever is playing elsewhere moves to the
  bathroom speaker. If nothing is playing, your "Shower" playlist starts (a YouTube Music or
  Apple Music playlist with that name).
- Softer volume during sleep mode and before 9am.
- Pauses five minutes after you've left the bathroom.
- "Jarvis, skip", "louder", "play something upbeat" from the bathroom Voice PE.
- A "Shower music" switch in Home Assistant turns the behaviour off (for
  guests, or for a quiet shower).

This makes the bathroom the first stage of the sound system: the Music
Assistant server (already in the stack) gets switched on with the Roam 2.

### "Champloo" scene

A lo-fi / Nujabes playlist through Music Assistant on the existing Sonos Roam 2
(no new speaker).

## Laundry

- **Vibration sensors** on the washer cabinet and on the dryer: "The washer
  has finished" / "The dryer has finished", spoken in the room you're in
  (already in `packages/apartment.yaml`).
- **Wet laundry nudge:** if the washer finished 35 minutes ago and the dryer
  hasn't started, Jarvis suggests moving it, up to three times an hour apart.
- **Leak sensor** on the floor behind the washer.

## Water

Leak sensors behind the washer, under the vanity sink, and beside the toilet
supply line. Any leak: immediate spoken alarm and critical phone alert (the
existing whole-home leak automation).

## Litter box (if it goes here)

Room for it: the toilet nook corner, away from the baseboard heater. Two
cautions: the washer/dryer's noise and vibration put some cats off, and the
door must stay ajar (a door stop holds it). The front closet is the
alternative; see the entry plan. The litter kit (vibration sensor on the box,
air-quality sensor, small purifier) goes wherever the box does.

## Extras for the tech-lover

- **Voice PE on the end of the vanity**, away from the tub: "Jarvis, ten minutes"
  while doing your hair, controlling the shower music, lights without wet
  hands. (Now recommended rather than optional, given the shower music.)
- **Bluetooth body-composition scale** (Xiaomi Mi Body Composition Scale 2):
  read locally through the server's Bluetooth: weight and body composition
  history in Home Assistant, no cloud account. Fits the protein and creatine
  on the kitchen rack.

## Shopping list

| # | Qty | Device | Role | ~Price |
|---|---|---|---|---|
| 1 | 4 | Philips Hue White Ambiance bulbs (check base) | Vanity bar | $100 |
| 2 | 1 | Lutron Aurora | Toggle light switch stays on, becomes a dimmer | $40 |
| 3 | 1 | ESP32 WLED controller + short strip | Toe-kick night light | $35 |
| 4 | 1 | Aqara Motion Sensor P1 | Occupancy | $25 |
| 5 | 1 | Aqara door/window sensor | Bathroom door (occupancy, privacy); label it `interior` | $15 |
| 6 | 1 | Aqara temperature/humidity sensor | Shower detection, fan control | $20 |
| 7 | 1 | SwitchBot Bot (+ ESP32 Bluetooth proxy if needed) | Flips the exhaust fan switch | $45 |
| 8 | 3 | Aqara water leak sensors | Washer, vanity, toilet | $54 |
| 9 | 2 | Aqara vibration sensors | Washer and dryer finished | $40 |
| 10 | 1 | Home Assistant Voice Preview Edition | Voice in the bathroom; controls the shower music | $59 |
| 12 | 1 | Sonos Roam 2 | Waterproof Wi-Fi speaker for shower music; joins the whole-home system | $180 |
| 11 | 1 | Xiaomi Mi Body Composition Scale 2 (optional) | Local weight/body tracking | $35 |
| | | | **Total** | **~$650** (~$615 without the scale) |

Litter kit, wherever the box goes: vibration sensor ($20), IKEA VINDSTYRKA
($40), IKEA STARKVIND purifier ($230): ~$290.

## Routines (in `packages/bathroom.yaml`)

| Routine | What happens |
|---|---|
| Occupied | Vanity bar on (neutral white); off a minute after you leave |
| Occupied in sleep mode | Only the toe-kick, 5% amber (stays amber whatever the décor) |
| Shower | Fan on at 70% humidity, off when it clears |
| Washer / dryer done | Announced where you are |
| Washing left in the washer | Up to three gentle reminders |
| Leak | Spoken alarm, critical phone alert |
| Shower starts | Music moves to the bathroom speaker (or the Shower playlist starts) |
| Leave the bathroom | Music pauses after 5 minutes |
