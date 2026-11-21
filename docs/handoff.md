# Handoff: where things stand

Last updated 2026-11-21, at the end of the planning conversation that created
this repository. Update this file whenever work pauses.

## Done

- Whole setup designed: Home Assistant in Docker on the Minisforum V3 server
  beside RomM, Claude as Jarvis (Haiku 5.5 voice agent, Opus 5.5 writer), local
  voice ("Hey Jarvis", Piper en_GB-alan), SLZB-MR1 Zigbee + Thread coordinator,
  Music Assistant, nightly backups to Proton Drive, Tailscale.
- Every room of apartment 1 planned with shopping lists and automations:
  `docs/homes/apartment-1/summary.md` has totals (~$5,370 full, ~$4,490
  budget) and the buying order (cat and safety phases last, by choice).
- Persona text for the claude.ai account and the Jarvis Project written
  (`assistant/`).
- Nothing has been bought or installed yet; the config is untested on real
  hardware.

## In progress

Working through `docs/backlog.md` **one item at a time**. Current item:

**1. Server battery charge limit.** The V3 is a tablet, always plugged in;
a battery held at 100% for months can swell. Step 1 is to run this over SSH
on the server (read-only) and share the output:

```bash
ls /sys/class/power_supply/
cat /sys/class/power_supply/BAT*/capacity
cat /sys/class/power_supply/BAT*/charge_control_end_threshold 2>/dev/null || echo "no Linux charge limit"
cat /sys/class/power_supply/BAT*/charge_types 2>/dev/null
```

- If a threshold file exists: set 80% with a small persistent setting.
- If not: look for a charge-limit option in the BIOS (Delete key at boot).
- If neither: a smart plug on the charger, switched by Home Assistant at
  80% / 40%.

Next items after this: UPS for the gateway/coordinator/switch, the Jarvis HUD
dashboard, VR mode, media ducking for calls, storage, then the open questions.

## How work continues

- Conversations happen in the claude.ai **Jarvis Project**, which reads this
  repository as knowledge.
- Project chats can read the repo but not change it. When something is
  decided there, the chat ends with a note of what to add to
  `docs/decisions.md` / `docs/backlog.md` / this file; those notes get
  committed from a Claude Code session (or edited directly on GitHub).
- Hands-on work on the server (running commands, editing config, deploying)
  needs a Claude Code session with access to the server; Project chats can
  only advise.
