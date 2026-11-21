# Bathroom and laundry

Long vanity with one sink, a four-light vanity bar over a large mirror, tub
with shower curtain, toilet in a nook at the far end beside a hot-water
baseboard, and a GE stacked washer/dryer unit (top-load washer, electric dryer,
mechanical dials) between the vanity and the toilet. Ceiling exhaust fan. The
light and the fan are on separate switches. Inward-swinging door.

**To check:** the vanity bar's bulb base (standard E26, or small G9/candelabra
behind those glass shades), and whether the light switch is a toggle or a
flat rocker.

## Lighting

| Item | Role |
|---|---|
| 4 Philips Hue White Ambiance bulbs in the vanity bar (if E26; colour isn't needed here) | Bright neutral light by day, warm in the evening |
| Lutron Aurora on the light switch (toggle switches) or a guard (rockers) | Keeps the bulbs powered |
| WLED strip in the toe-kick under the vanity | Night light: 5% amber for 3am trips, never the bright bar |
| Aqara P1 motion sensor + door contact sensor | Occupancy that holds while you're behind the shower curtain (door shut + motion = occupied until the door opens) |

## Shower and air

- **Temperature/humidity sensor:** the shower shows up as a humidity spike.
- **Exhaust fan:** hard-wired with its own switch, so a **SwitchBot Bot** in
  switch mode flips it: on when humidity passes 70%, off once it's back under
  60% for 10 minutes. Stops mould and steamed-up mirrors with no one
  remembering. (It's Bluetooth: the ESP32 Bluetooth proxy planned for the
  kitchen, or a second one, brings it in range of the server.)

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
  while doing your hair, music in the shower through Music Assistant later,
  lights without wet hands.
- **Bluetooth body-composition scale** (Xiaomi Mi Body Composition Scale 2):
  read locally through the server's Bluetooth: weight and body composition
  history in Home Assistant, no cloud account. Fits the protein and creatine
  on the kitchen rack.

## Shopping list

| # | Qty | Device | Role | ~Price |
|---|---|---|---|---|
| 1 | 4 | Philips Hue White Ambiance bulbs (check base) | Vanity bar | $100 |
| 2 | 1 | Lutron Aurora (or a $8 guard for a rocker switch) | Light switch stays on | $40 |
| 3 | 1 | ESP32 WLED controller + short strip | Toe-kick night light | $35 |
| 4 | 1 | Aqara Motion Sensor P1 | Occupancy | $25 |
| 5 | 1 | Aqara door/window sensor | Bathroom door (occupancy, privacy) | $15 |
| 6 | 1 | Aqara temperature/humidity sensor | Shower detection, fan control | $20 |
| 7 | 1 | SwitchBot Bot (+ ESP32 Bluetooth proxy if needed) | Flips the exhaust fan switch | $45 |
| 8 | 3 | Aqara water leak sensors | Washer, vanity, toilet | $54 |
| 9 | 2 | Aqara vibration sensors | Washer and dryer finished | $40 |
| 10 | 1 | Home Assistant Voice Preview Edition (optional) | Voice in the bathroom | $59 |
| 11 | 1 | Xiaomi Mi Body Composition Scale 2 (optional) | Local weight/body tracking | $35 |
| | | | **Total** | **~$470** (~$375 without the optional two) |

Litter kit, wherever the box goes: vibration sensor ($20), IKEA VINDSTYRKA
($40), IKEA STARKVIND purifier ($230): ~$290.

## Routines (in `packages/bathroom.yaml`)

| Routine | What happens |
|---|---|
| Occupied | Vanity bar on (neutral white); off a minute after you leave |
| Occupied in sleep mode | Only the toe-kick, 5% amber |
| Shower | Fan on at 70% humidity, off when it clears |
| Washer / dryer done | Announced where you are |
| Washing left in the washer | Up to three gentle reminders |
| Leak | Spoken alarm, critical phone alert |
