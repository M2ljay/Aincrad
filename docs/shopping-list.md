# Shopping list

For the current home specifically, see [homes/apartment-1/plan.md](homes/apartment-1/plan.md).

Prices are rough US street prices. Buy the **core** first; everything else can
come room by room once the hub works.

## Core (about $210-225)

| Item | Why | ~Price |
|---|---|---|
| APC BE600M1 UPS | Battery outlets for the AT&T gateway (fibre built in), SLZB-MR1 and 8-port switch. The V3 stays on a wall outlet: its own battery covers it, and its charger is the power-cut signal. | $86 |
| SMLIGHT SLZB-MR1 multi-radio coordinator (Ethernet/PoE) | Two radios: Zigbee for today's devices, Thread for Matter devices later, both at once. Plugs into a free LAN port on the gateway, so it doesn't depend on the server's Wi-Fi or USB. | $65 |
| USB-C Ethernet adapter (recommended) | The server is Wi-Fi only; a cable makes the house brain rock-solid. Skip if the server can't be near the gateway. | $15 |
| Home Assistant Voice Preview Edition | Smart speaker with Claude behind it. Start with one in the main room. | $59 |

## Starter devices (pick what fits your home)

Zigbee is the default choice: cheap, local, doesn't clutter your Wi-Fi, and
each mains-powered device strengthens the mesh.

| Item | Use | ~Price |
|---|---|---|
| Zigbee smart plugs (Third Reality, IKEA INSPELNING) x2-3 | Lamps, fans, coffee maker; also extend the mesh | $10-15 ea |
| Door/window contact sensors (Aqara, IKEA PARASOLL) | Front/back door, garage; powers "left open" alerts and goodnight report | $10-20 ea |
| Motion sensors (Aqara P1, Philips Hue) | Hallway/bathroom lights, occupancy | $20-40 ea |
| Smart bulbs (IKEA TRADFRI, Philips Hue, Zigbee) | Main rooms | $10-15 ea |
| Temperature/humidity sensors (Aqara, Sonoff SNZB-02) | Per-room climate | $10-15 ea |
| Water leak sensors | Under sinks, water heater, washer | $15 ea |

## For the Jarvis feel

| Item | Why | ~Price |
|---|---|---|
| A Voice Preview Edition per main room | Jarvis answers and speaks in the room you're in | $59 ea |
| mmWave presence sensor per main room (Aqara FP1E Zigbee, or Aqara FP2 Wi-Fi) | Unlike motion sensors, they detect you sitting still, so Jarvis knows you're still on the couch | $50-80 ea |
| Wall tablet (any Android tablet or Fire HD + a mount) | Always-on control panel by the door or kitchen; can be styled as a HUD | $80-150 |

## Room kits ("maximum tech" in every room)

Fitted per room type; everything renter-friendly. Prices approximate.

| Room | Kit | ~Cost |
|---|---|---|
| **Every room** | Voice speaker, mmWave presence sensor, temp/humidity sensor, 2-3 smart bulbs, 1-2 smart plugs, contact sensor on each window | $220-300 |
| **Living room** | + IR blaster (TV, AC, soundbar), TV integration (most smart TVs work with HA), motorised blind/curtain retrofit (Bluetooth or Zigbee, clips onto existing rod or tilt wand), air-quality sensor | +$120-200 |
| **Bedroom** | + blind/curtain retrofit (sunrise wake-up), bedside button (goodnight/lights), optional bed presence or vibration sensor | +$80-150 |
| **Kitchen** | + leak sensors (sink, dishwasher, fridge), plug with energy monitoring (coffee maker, kettle), under-cabinet light strip on a plug | +$60-100 |
| **Bathroom** | + leak sensor, humidity-triggered fan only if the fan is on a plug-in (no rewiring), night-light bulb | +$30-60 |
| **Entry** | + contact sensor on the apartment door, small button by the door (leaving/arriving scenes), optional retrofit lock (lease permitting) | +$30-60 |
| **Whole home** | Robot vacuum with HA support, 1 indoor camera (optional) | $300-600 |

Rule of thumb: about $300 per room plus $300-600 whole-home. Buy room by room
so each one is fully working before the next.

## Renting: the ground rules

Everything here should leave with you when you move out, and nothing should
need the landlord's permission:

- **No rewiring.** Smart bulbs and plugs instead of wall switches.
- **No holes.** Battery sensors mount with the adhesive they come with or
  Command strips; the Voice speaker and tablet stand on furniture.
- **Keep every original part** (thermostat, bulbs, anything swapped) in a
  labelled box to put back before you leave.
- **Water leak sensors are especially worth it** in a rental: a leak under the
  sink that reaches the unit below becomes your problem fast.
- **Apartment AC/heat** (window unit, wall unit, mini-split): an IR blaster
  like the Broadlink RM4 Mini (~$25) lets Jarvis control it through its remote
  codes, locally, without touching the unit.

## Bigger items (check your lease first)

- **Smart lock**: only a *retrofit* lock that fits over the inside thumb-turn
  and keeps the existing key and cylinder, and only if the lease allows it.
  Many leases require landlord access with their key, which a retrofit keeps
  working. Skip it entirely if the building manages the locks.
- **Thermostat**: if the apartment has its own wall thermostat, swapping it is
  reversible, but ask the landlord first and keep the original. If heat is
  building-controlled, skip it and use the IR blaster or smart plugs for
  portable units.
- **Cameras**: indoor only, pointed at your own space. Exterior or hallway
  cameras usually aren't yours to install in an apartment building. Prefer
  ones with local streaming (RTSP/ONVIF) over cloud-only ones.

## Buying rules

- Look for **Zigbee** or **Matter** on the box. Avoid devices that only work
  through their own app and cloud.
- Before buying a Zigbee device, check it at zigbee2mqtt.io/supported-devices.
- Skip extra brand hubs (Hue Bridge, Aqara Hub). The coordinator replaces them.
