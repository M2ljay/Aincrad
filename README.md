# home-hub

A home assistant with Claude as the brain: smart-home control, voice around the
house and on both phones, calendar, and daily routines.

```
 Phones (iOS + Android)        Voice speakers          Claude Desktop (MCP)
         \                          |                        /
          \                         v                       /
           +------------->  Home Assistant  <--------------+
                       (on the RomM box, Docker)
                          |        |        \
                 Claude API     Zigbee2MQTT   Google Calendar / Proton Bridge
             (home + writer      (SLZB-06M)
                agents)             |
                              lights, plugs, sensors, locks
```

**Why this shape:** Home Assistant is always on and runs everything locally, so
lights and alerts keep working if the internet drops. Claude handles anything
that needs understanding: voice requests, your schedule, writing the morning
brief. Security actions (unlock, garage, alarm) always need a tap on your phone.

## What's here

| Path | What |
|---|---|
| `docker-compose.yml` | Home Assistant, MQTT, Zigbee2MQTT, Matter, optional Proton Bridge |
| `homeassistant/packages/` | Routines, assistant tools, security rules, phone/calendar settings |
| `assistant/` | Instructions for the two Claude agents |
| `docs/shopping-list.md` | What to buy, core first |
| `docs/setup.md` | Phase-by-phase setup |
| `scripts/check-host.sh` | Checks whether the RomM box can run this |

## What it does once set up

- "Turn the living room down to 30%", "Is the back door shut?", "What's on my
  calendar tomorrow?", "Goodnight". Spoken to a speaker or your phone.
- Morning brief on both phones: today's events, weather, one practical note.
- 15-minute reminder before each calendar event.
- Everyone leaves: lights off, alert if anything is open or unlocked, one-tap "lock all".
- Door left open 10 minutes: alert.
- Optional: alerts for mail from important senders in Proton.

## Limits

- Claude can't make or take phone calls.
- Locks, garage and alarm are never controlled by voice alone, by design.
- The Claude API is billed per use, separate from a Claude.ai subscription.
