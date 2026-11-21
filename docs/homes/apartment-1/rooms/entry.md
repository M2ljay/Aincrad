# Entry and closets

The front door opens straight into the living room beside the couch. Two light
switches and the old White-Rodgers thermostat are on the wall next to it.
Three closets: a coat closet (coats and shoes, full), a utility closet
(shelves, cleaning supplies, and the apartment's breaker panel), and the
bedroom's walk-in.

## Entry

| Item | Role |
|---|---|
| Contact sensor on the front door (in the living-room list) | Arrivals, departures, alerts when asleep or away |
| Aqara vibration sensor on the front door | Knock detection: "Someone's knocking at the front door"; phones if nobody's home |
| Aqara Wireless Mini Switch beside the light switches | Press = leaving, hold = I'm home |
| FP2's entry zone (living-room sensor) | Sees you arrive or head for the door |

**Leaving** (button, or "Jarvis, I'm heading out"): Jarvis tells you anything
still open or unlocked before you go, then lights, media and AC go off 30
seconds later. Getting home triggers the existing welcome.

**Smart lock (optional, lease permitting):** a retrofit lock over the inside
thumb-turn keeps the existing key and the landlord's access. The tech-lover
pick is a Matter-over-Thread model (Aqara, Nuki, SwitchBot), which would be the
first device on the SLZB-MR1's Thread radio. Unlocking always goes through
phone confirmation (`request_unlock`). Not in the totals until the lease is
checked.

## Litter box: recommendation

**The utility closet**, over the bathroom:
- Quiet and low-traffic; the bathroom's washer/dryer is loud and vibrates,
  which puts many cats off.
- Keeps litter dust and odour out of the room where you shower and play
  music; damp air also makes litter clump and smell sooner.
- Far enough from the feeding station by the kitchen bin (cats don't like
  eating near their toilet).

To make it work:
- Clear the floor on the side away from the **breaker panel**, which must stay
  reachable.
- Hold the door ajar with a no-drill latch strap or door stop, so the cat can
  always get in.
- **Air:** the IKEA VINDSTYRKA inside watches odour (VOC); the STARKVIND
  purifier sits just outside in the hallway, cleaning the closet, hallway and
  bathroom air.
- A vibration sensor on the box logs visits and reminds you to scoop.
- A battery motion light inside so you can see when scooping.

## Closet lights

The coat and utility closets have no light. Battery motion-activated LED
bars (~$15 each, no smart connection needed) light them when the door opens.
Not everything needs Jarvis.

## Shopping list

| # | Qty | Device | Role | ~Price |
|---|---|---|---|---|
| 1 | 1 | Aqara vibration sensor | Front door knock detection | $20 |
| 2 | 1 | Aqara Wireless Mini Switch | Leaving / home button | $15 |
| 3 | 1 | Vibration sensor for the litter box | Visit log, scoop reminder | $20 |
| 4 | 1 | IKEA VINDSTYRKA (Zigbee) | Litter odour (VOC) in the closet | $40 |
| 5 | 1 | IKEA STARKVIND purifier (Zigbee) | Hallway, just outside the closet | $230 |
| 6 | 2 | Battery motion LED bars | Coat and utility closet lights | $30 |
| 7 | 1 | No-drill door latch strap / stop | Keeps the utility closet open for the cat | $10 |
| | | | **Total** | **~$365** |

Optional: retrofit smart lock, $200-280, after a lease check.
