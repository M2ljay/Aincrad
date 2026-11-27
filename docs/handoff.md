# Handoff

## Core (gaming PC) over MQTT, branch `core-mqtt`

- `homeassistant/packages/core_pc.yaml`: sleep mode published for Core, lights down during games, a movie scene
  while Nuvio or Stremio plays. Core's side is Eternal Core batch 2 (`docs/eternal/BATCH-2.md` in that repo).
- Waiting for: the `core` broker login on serverv3, the bridge turned on in Core, and the real entity names
  (replace `livingroom_pc`). Then check the dim levels with the lights in the living room.
