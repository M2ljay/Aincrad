# Apartment 1: summary and buying order

Everything planned, room by room. Detailed plans in `rooms/`.

## Totals

| Area | Full | Budget | Plan |
|---|---|---|---|
| Foundation (SLZB-MR1 coordinator, USB-C Ethernet adapter for the server) | $80 | $80 | `docs/shopping-list.md` |
| Bedroom (incl. portable AC with heat, purifier) | $1,480 | $1,270 | `rooms/bedroom.md` |
| Living room and dining (incl. network switch, purifier, camera) | $1,195 | $935 | `rooms/living-room.md` |
| Kitchen (incl. cat feeding station, wall tablet) | $920 | $575 | `rooms/kitchen.md` |
| Bathroom and laundry (incl. shower music) | $650 | $615 | `rooms/bathroom.md` |
| Entry and closets (incl. litter setup) | $365 | $335 | `rooms/entry.md` |
| **Total** | **~$4,690** | **~$3,810** | |

Not included: the sound system's later stages (receiver, speakers, sub:
~$1,750-2,800 to start), an optional smart lock, houseplant sensors.

Running costs: Claude API about $3-5 a month (Haiku voice, Opus writer);
Proton Duo already paid; Tailscale, Home Assistant, Music Assistant and all
local voice software free.

## Buying order

Each phase works on its own. Spread it out however suits.

| Phase | What | ~Cost | Why now |
|---|---|---|---|
| **1. Foundation** | SLZB-MR1, USB-C Ethernet adapter, 8-port switch, living-room Voice PE | ~$180 | Brings Jarvis online; everything else plugs into this |
| **2. Safety** | All leak sensors, door/window contacts, smoke alarm, patio door bar, freezer probe, front-door vibration sensor | ~$350 | Protects the home (and the deposit) from day one |
| **3. Cat-ready** | Feeder, fountain kit, litter kit (sensor, VINDSTYRKA, hallway STARKVIND, latch), check houseplants | ~$500 | The cat is coming soon |
| **4. Shower music** | Sonos Roam 2, bathroom Voice PE, Music Assistant switched on | ~$240 | A must |
| **5. Bedroom** | Lighting, FP2, buttons, blackout curtain + motor, blind motor, AIR-1, purifier | ~$1,000 | Sleep and daily comfort |
| **6. Living room** | Lighting and TV sync, FP2, Tap Dial, air mouse, blinds, IR blaster, AIR-1, purifier | ~$900 | Evenings, gaming, films |
| **7. Kitchen and bathroom** | Lights, motion, appliance plugs, dishwasher sensor, fan Bot, toe-kick light | ~$550 | Everyday convenience |
| **8. Climate** | Bedroom portable AC with heat (before summer) | ~$380 | Seasonal |
| **9. Extras** | Kitchen tablet, kitchen Voice PE, Cube, scale, SwitchBot coffee Bot, camera | ~$500 | When it's fun |
| **10. Sound system** | Receiver, bookshelf pair, sealed sub | ~$1,750+ | Low priority, staged |

## Software, alongside phase 1 (free)

1. Server prep (`docs/server.md`): grow the disk, Bluetooth, clone to `/srv/aincrad`.
2. Home Assistant up (`docs/setup.md`), Anthropic agents, local voice.
3. Backups (`docs/backups.md`), then the Proton Drive upload once `proton-drive --help` is shared.
4. Tailscale on the server, both phones and the Steam Frame.
5. Home Assistant app on both phones; HASS.Agent on the gaming PC and the Flow Z13.
