# Apartment plan

One bedroom, one bath, about 750 sq ft. Open kitchen and living/dining (25'x18')
with a sliding door to the balcony, bedroom (15'x11') with a walk-in closet,
bathroom with the stacked washer/dryer beside it, three hall/entry closets.
Everything below is renter-friendly: no wiring, no drilling.

## Zones and devices

### Living / dining (open plan with the kitchen)
- Voice speaker on a shelf or console (one covers living, dining and kitchen).
- **Aqara FP2** presence sensor (Wi-Fi). It splits one big room into zones
  (couch, dining table, entry), so Jarvis knows you're on the couch, not just "in the room".
- Smart bulbs in floor/table lamps (3); temp/humidity + air-quality sensor.
- One IR blaster that sees both the TV and the Frigidaire AC (the apartment's
  only AC is in this room).
- Contact sensor on the balcony slider.
- Curtain motors that clip onto a curtain rod for the slider (needs curtains on a rod).

### Kitchen
- Leak sensors under the sink and next to the dishwasher.
- Contact sensor on the fridge door (left-open alert).
- Energy-monitoring plug for the coffee maker; adhesive light strip under the
  cabinets on a plug.
- Motion sensor for hands-free kitchen light.

### Bathroom and laundry
- Leak sensors under the sink and behind the washer/dryer.
- Vibration sensors on the washer and dryer (laundry-done announcements).
- Humidity sensor; night-light bulb with a motion sensor for 3am trips.

### Bedroom
- Voice speaker on the nightstand.
- **Aqara FP1E** presence sensor (Zigbee); detects you lying still.
- Smart bulbs in bedside lamps (2); temp/humidity sensor.
- Curtain motor on the window (sunrise wake-up).
- A button on each side of the bed (goodnight / lights).
- No AC in here: a fan on a smart plug, so Jarvis can run it with the living-room
  AC on hot nights to pull cool air through.
- Walk-in closet: motion sensor + smart bulb (light on as you walk in), if the
  closet has a light fixture.

### Entry
- Contact sensor (with vibration for knocks) on the apartment door.
- Button by the door: "leaving" / "home" scenes.
- Retrofit lock over the existing thumb-turn, only if the lease allows.

### Balcony
- Outdoor temperature sensor (real local weather for the morning brief).
- Outdoor-rated smart plug for string lights.

### Whole apartment
- Robot vacuum with Home Assistant support (open plan + hard floors suit one
  well); runs when everyone has left.
- Zigbee mesh: the plugs act as repeaters, so coverage is easy at this size.

## What Jarvis can do with it

- "Laundry's done, sir." (spoken in the room you're in)
- Leak anywhere: immediate spoken alarm, even during quiet hours, plus phones.
- Fridge door open 3 minutes: a reminder.
- Leaving with the balcony door open: a warning before you're out of reach.
- Sunrise wake-up: bedroom curtains open gradually at alarm time.
- Couch zone + evening: dims the lights for a film when the TV turns on.
- Vacuum runs once nobody's home and reports when it's done.

## Budget and order

| Phase | What | ~Cost |
|---|---|---|
| 1. Core | Coordinator, Ethernet adapter, living-room speaker | $115 |
| 2. Safety | 4 leak sensors, door + balcony contacts, fridge contact | $100 |
| 3. Living / kitchen | FP2, bulbs, plugs, light strip, IR blaster, sensors, air quality | $300 |
| 4. Bedroom | Speaker, FP1E, bulbs, curtain motor, buttons, closet light | $250 |
| 5. Bath / laundry / balcony | Vibration sensors, humidity, night light, outdoor sensor + plug | $110 |
| 6. Extras | Living-room curtain motors, robot vacuum | $400-650 |

About **$1,300-1,500 in total**, or **~$875 without phase 6**. Each phase works on its own.

## Heating and cooling (from photos, Nov 2026)

**Heat: hot-water baseboard.** Fin-tube baseboard along the walls, fed by the
building's boiler; the apartment's breaker panel has no heating circuit (its
circuits are range, dryer, washer, A.C., kitchen plugs). The wall thermostat
(White-Rodgers, non-programmable) may open a valve for this unit's loop, or it
may be left over. Test: set it to HEAT, 5°F above room temperature, and check
whether the baseboard pipes warm within 30 minutes (and back off when lowered).

- **If it responds:** a smart thermostat can replace it (landlord's OK, keep
  the original). It's likely a 2-wire heat-only connection, which narrows the
  choice: check the wires before buying.
- **If not:** heat is the building's. Jarvis still tracks temperature per room
  and can tell you when it's too cold to report to the landlord.

**Cooling: Frigidaire through-the-wall AC in the living room** (the only AC),
with an IR remote. Controlled by
an IR blaster (Broadlink RM4 Mini, ~$25) placed with a clear line of sight to
the unit, plus the SmartIR integration (installed via HACS), which provides
ready-made Frigidaire remote codes. The result is a normal thermostat card in
Home Assistant: mode, temperature, fan speed, and voice control
("Jarvis, cool the bedroom to 70"). Use a room temperature sensor for the
reading, since the unit doesn't report its state back.
