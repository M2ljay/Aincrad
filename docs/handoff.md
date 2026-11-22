# Handoff: where things stand

Last updated 2026-11-22. Update this file whenever work pauses.

## Done

- Whole setup designed: Home Assistant in Docker on the Minisforum V3 server
  beside RomM, Claude as Jarvis (Haiku 5.5 voice agent, Opus 5.5 writer, both
  effort Low), local voice ("Hey Jarvis", Piper en_GB-alan), SLZB-MR1 Zigbee +
  Thread coordinator, Music Assistant, nightly backups to Proton Drive,
  Tailscale.
- Every room of apartment 1 planned with shopping lists and automations:
  `docs/homes/apartment-1/summary.md` has totals and the buying order (cat and
  safety phases last, by choice).
- **The software stack is running on serverv3** (server setup steps 1-7):
  Home Assistant, Mosquitto, Matter server and local voice, without the
  coordinator yet. Backups upload to Proton Drive. Battery capped at 80%.
  See `docs/decisions.md` for tonight's details.
- No smart-home hardware bought yet.

## Next

1. **HASS.Agent on the PCs** (gaming PC and ROG Flow Z13): PC status and
   commands in Home Assistant, the PC remote, sleep at goodnight.
2. **Jarvis HUD dashboard.**
3. **VR mode.**

Then the rest of `docs/backlog.md` (UPS questions, pruning, restore test,
Bluetooth in Docker).

## How work continues

- Conversations happen in the claude.ai **Jarvis Project**, which reads this
  repository as knowledge.
- Project chats can read the repo but not change it. When something is
  decided there, the chat ends with a note of what to add to
  `docs/decisions.md` / `docs/backlog.md` / this file; those notes get
  committed from a Claude Code session (or edited directly on GitHub).
- Hands-on work on the server needs a session with access to it; the server
  pulls this repo with a read-only deploy key.
