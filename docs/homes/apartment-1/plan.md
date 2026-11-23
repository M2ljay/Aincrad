# Mark I (apartment 1): plan

**Start with [summary.md](summary.md)** for totals and buying order. The room
plans in `rooms/` are the detailed, current versions; the sections below are
the original overview.

One bedroom, one bath, about 750 sq ft, on the ground floor with a patio. Open kitchen and living/dining (25'x18')
with a sliding door to the patio, bedroom (15'x11') with a walk-in closet,
bathroom with the stacked washer/dryer beside it, three hall/entry closets.
Everything below is renter-friendly: no wiring, no drilling.

## Zones and devices

### Living / dining (open plan with the kitchen)

Detailed plan: [rooms/living-room.md](rooms/living-room.md) (~$1,195, sound system separate). Earlier summary:

- Voice speaker on a shelf or console (one covers living, dining and kitchen).
- **Aqara FP2** presence sensor (Wi-Fi). It splits one big room into zones
  (couch, dining table, entry), so Jarvis knows you're on the couch, not just "in the room".
- Smart bulbs in floor/table lamps (3); temp/humidity + air-quality sensor.
- One IR blaster that sees both the TV and the Frigidaire AC (the apartment's
  only AC is in this room).
- Contact sensor on the patio slider.
- Vertical blinds: a bead-chain motor on each blind's tilt chain (see Windows).

### Angel's office (the dining area)

Detailed plan: [rooms/angel-office.md](rooms/angel-office.md).

### Kitchen

Detailed plan: [rooms/kitchen.md](rooms/kitchen.md) (~$920 with the cat station, budget ~$575). Earlier summary:

- Leak sensors under the sink and next to the dishwasher.
- Contact sensor on the fridge door (left-open alert).
- Energy-monitoring plug for the coffee maker; adhesive light strip under the
  cabinets on a plug.
- Motion sensor for hands-free kitchen light.

### Bathroom and laundry

Detailed plan: [rooms/bathroom.md](rooms/bathroom.md) (~$650 including shower music). Earlier summary:

- Leak sensors under the sink and behind the washer/dryer.
- Vibration sensors on the washer and dryer (laundry-done announcements).
- Humidity sensor; night-light bulb with a motion sensor for 3am trips.

### Bedroom

Detailed plan: [rooms/bedroom.md](rooms/bedroom.md). Summary:

- Voice speaker on the nightstand.
- **Aqara FP2** presence sensor with bed and desk zones.
- Smart bulbs in bedside lamps (2); temp/humidity sensor.
- Bead-chain motor on the blind's tilt chain (sunrise wake-up: slats tilt open).
- A button on each side of the bed (goodnight / lights).
- No AC in here: a fan on a smart plug, so Jarvis can run it with the living-room
  AC on hot nights to pull cool air through.
- Walk-in closet: motion sensor + smart bulb (light on as you walk in), if the
  closet has a light fixture.

### Entry
- Contact sensor (with vibration for knocks) on the apartment door.
- Button by the door: "leaving" / "home" scenes.
- Retrofit lock over the existing thumb-turn, only if the lease allows.

### Patio
Not automated: it's a sitting space. Only the patio door is covered (contact
sensor, vibration sensor, security bar, blinds; see the living room).

### Whole apartment
- Robot vacuum with Home Assistant support (open plan + hard floors suit one
  well); runs when everyone has left.
- Zigbee mesh: the plugs act as repeaters, so coverage is easy at this size.
- Optional: Zigbee soil-moisture sensors in the houseplants (~$15 each):
  water only when needed, which stops fungus gnats.

## Windows

Every window has vertical blinds with a bead chain on the left that tilts the
slats. The landlord's blinds stay as they are; a **Zigbee bead-chain motor**
(about $40-60 each) loops onto the existing chain and pulls it, turning the tilt
into something Jarvis controls: open, closed or anywhere between.

- Check before buying: the chain is a continuous loop, and the bead size
  (usually 4.5 mm; the motor must match).
- Mount the motor on the wall or sill beside the chain with strong removable
  adhesive strips, so nothing is drilled.
- It tilts the slats (light and privacy) rather than drawing the blinds to the
  side, which suits wake-up, privacy at night and keeping the sun off the TV.

## What Jarvis can do with it

- "Laundry's done, sir." (spoken in the room you're in)
- Leak anywhere: immediate spoken alarm, even during quiet hours, plus phones.
- Fridge door open 3 minutes: a reminder.
- Leaving with the patio door open: a warning before you're out of reach.
- Sunrise wake-up: bedroom blinds tilt open gradually at alarm time.
- Sun on the screen or a hot afternoon: living-room blinds tilt closed.
- Couch zone + evening: dims the lights for a film when the TV turns on.
- Vacuum runs once nobody's home and reports when it's done.

## Budget and order

| Phase | What | ~Cost |
|---|---|---|
| 1. Core | Coordinator (SLZB-MR1), Ethernet adapter, living-room speaker | $140 |
| 2. Safety | 4 leak sensors, door + patio contacts, fridge contact | $100 |
| 3. Living / kitchen | FP2, bulbs, plugs, light strip, IR blaster, sensors, air quality | $300 |
| 4. Bedroom | Full plan in rooms/bedroom.md (lighting, window, doorway fan, purifier, CO2) | ~$1,175 (budget ~$965) |
| 5. Bath / laundry | See rooms/bathroom.md | ~$650 |
| 6. Extras | Living-room blind motors, robot vacuum | $350-600 |

About **$1,300-1,500 in total**, or **~$875 without phase 6**. Each phase works on its own.

## Heating and cooling (from photos, Nov 2026)

**Heat: hot-water baseboard, treated as building-controlled.** Fed by the
building's boiler; the apartment's breaker panel has no heating circuit, and
the wall thermostat (White-Rodgers) is assumed not to control anything. No
smart thermostat. Instead `packages/heat_watch.yaml` averages the indoor
temperature sensors, alerts when the apartment stays below a set temperature
(default 66°F) for an hour in heating season, and records each episode in a
"Heat log" to-do list with time, coldest room and outside temperature: a
ready-made record for the landlord.

**Cooling: Frigidaire through-the-wall AC in the living room** (the only AC),
with an IR remote. Controlled by
an IR blaster (Broadlink RM4 Mini, ~$25) placed with a clear line of sight to
the unit, plus the SmartIR integration (installed via HACS), which provides
ready-made Frigidaire remote codes. The result is a normal thermostat card in
Home Assistant: mode, temperature, fan speed, and voice control
("Jarvis, cool the bedroom to 70"). Use a room temperature sensor for the
reading, since the unit doesn't report its state back.
