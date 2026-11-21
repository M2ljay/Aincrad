# Shopping list

Prices are rough US street prices. Buy the **core** first; everything else can
come room by room once the hub works.

## Core (about $100-115)

| Item | Why | ~Price |
|---|---|---|
| SMLIGHT SLZB-06M Zigbee coordinator (Ethernet/PoE) | Talks to all Zigbee sensors, plugs and bulbs. Plugs into a free LAN port on the AT&T gateway, so it doesn't depend on the server's Wi-Fi or USB. | $40 |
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

## Bigger items (tell me about your home first)

- **Smart lock**: which one depends on your door and whether you rent. A
  Zigbee or Matter lock keeps it local.
- **Thermostat**: depends on your HVAC wiring (I need to know if you have a
  C-wire, and whether it's a heat pump).
- **Cameras/doorbell**: prefer ones with local streaming (RTSP/ONVIF) over
  cloud-only ones.

## Buying rules

- Look for **Zigbee** or **Matter** on the box. Avoid devices that only work
  through their own app and cloud.
- Before buying a Zigbee device, check it at zigbee2mqtt.io/supported-devices.
- Skip extra brand hubs (Hue Bridge, Aqara Hub). The coordinator replaces them.
