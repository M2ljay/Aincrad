# Setup, step by step

Do the phases in order. Each one is usable on its own.

## Phase 0: prepare the server (10 min)

Already confirmed: the server is Linux with Docker, so the stack runs as-is.
Do the one-time steps in [server.md](server.md) (grow the disk, Bluetooth,
clone to `/srv/aincrad`), then go to Phase 1.

<details><summary>Checking a different machine</summary>


Copy this repo to the box and run `./scripts/check-host.sh`. Send the output to
Claude. It shows whether the box can run the stack beside RomM:

- **Linux with Docker:** works as-is, this repo is written for that.
- **Unraid / TrueNAS / Proxmox:** better to run Home Assistant OS in a VM (it
  adds one-click add-ons and backups). The configs here still apply.
- **Windows or macOS with Docker Desktop:** host networking doesn't work
  properly there. Run Home Assistant OS in a VM instead.
- Needs roughly 2 GB free RAM and 20 GB disk.

</details>

## Phase 1: the hub (30 min)

```bash
cd /srv/aincrad
cp .env.example .env                       # fill in TZ, MQTT password, coordinator IP
cp homeassistant/secrets.yaml.example homeassistant/secrets.yaml
docker compose run --rm mosquitto mosquitto_passwd -c -b /mosquitto/config/passwd "$MQTT_USER" "$MQTT_PASSWORD"
#   (or replace the two variables with the values from .env)
docker compose up -d
```

1. Open `http://<box-ip>:8123` and create your Home Assistant account.
2. Settings > Devices & services > Add: **MQTT** (host `127.0.0.1`, port 1883,
   the MQTT login from `.env`) and **Matter** (`ws://localhost:5580/ws`).
3. Plug the SLZB-06M into the router, give it a fixed IP, put that IP in
   `.env`, then `docker compose restart zigbee2mqtt`. The Zigbee2MQTT UI is at
   `http://<box-ip>:8099`.

## Phase 2: Claude as the brain (15 min)

1. Create an API key at console.anthropic.com (Billing: this is pay-per-use,
   separate from a Claude.ai subscription. Voice commands typically cost a
   fraction of a cent each).
2. Settings > Devices & services > Add > **Anthropic**, paste the key.
3. Add two agents (conversation subentries):
   - **Jarvis**: model `claude-opus-5-5`, "Control Home Assistant" ON,
     instructions from `assistant/home-agent-prompt.md`.
     (For snappier voice replies you can pick `claude-haiku-5-5` here instead.)
   - **Jarvis (writer)**: same model, control OFF, instructions from
     `assistant/writer-agent-prompt.md`. Put its entity ID in the
     "Claude writer agent" helper.
4. Settings > Voice assistants > Add assistant named **Jarvis**:
   - Conversation agent: **Jarvis**. Turn on "Prefer handling commands locally"
     so simple things ("lights off") are instant and free; Claude handles the rest.
   - Speech: run the local voice containers
     (`docker compose --profile voice up -d`), add the Wyoming Protocol
     integration for each (127.0.0.1:10300 and 127.0.0.1:10200), and choose
     them here. Free, private, British voice (Piper `en_GB-alan`). Home
     Assistant Cloud's en-GB voices (e.g. Ryan) are the paid alternative.
   - Wake word: on each Voice speaker's device page set the wake word to
     **Hey Jarvis** (built in, runs on the speaker itself).
   - Make it the preferred assistant.
5. Settings > Voice assistants > **Expose**: expose lights, switches, climate,
   sensors and the scripts `agenda`, `house_status`, `announce`, `goodnight`,
   `request_unlock`. **Do not expose locks, garage doors or alarm panels.**

### Making it feel like Jarvis (after Phase 2)

1. Settings > Areas: put each speaker and each motion/presence sensor in its
   room. That's how Jarvis knows where to speak.
2. Add a **Local To-do** list called "Jarvis memory" (that's its long-term
   memory; you can read and edit it in the To-do panel).
3. Edit `packages/jarvis.yaml`: your person entities in "welcome home", your
   calendar in "heads-up", and set quiet hours + how you want to be addressed
   in Settings > Helpers.
4. Expose `jarvis_speak`, `jarvis_remember`, `jarvis_recall` to the assistant.

## Phase 3: phones (10 min per phone)

Install the **Home Assistant** app on the iPhone and the Android phone and log
in. Each phone becomes a device tracker (presence) and a notification target.

- Edit `homeassistant/packages/hub_settings.yaml` with each phone's
  `mobile_app_...` name, then Developer tools > YAML > Reload all.
- Settings > People: attach each phone to its person.
- **Android:** phone Settings > Apps > Default apps > Digital assistant >
  Home Assistant. Long-press the power button / say the wake word to talk to Claude.
- **iPhone:** the app ships an "Assist" Shortcut. Add it to Siri ("Hey Siri,
  Assist"), the Action Button, or the lock screen.
- Away from home, the app needs a way in. Easiest: **Home Assistant Cloud**
  (Nabu Casa, ~$65/yr, also funds HA development). Free alternative: Tailscale
  on the box and both phones.

## Phase 4: calendar (15 min)

1. Settings > Devices & services > Add > **Google Calendar** (it walks you
   through creating Google OAuth credentials).
2. Find your calendar's entity ID (e.g. `calendar.yourname_gmail_com`) and put
   it in the **Main calendar entity** helper and in `hub_event_reminder` in
   `packages/routines.yaml`.
3. Also connect **Google Calendar** in the Claude app (Settings > Connectors)
   so you can plan your schedule with Claude directly, outside the home.

## Phase 5: Proton Mail (optional, paid Proton plan)

Proton has no API for third parties; Proton Bridge is the supported way in.

```bash
docker compose run --rm protonmail-bridge init   # log in, then type `info` for the IMAP password
docker compose --profile email up -d
```

Then follow the steps at the top of `homeassistant/packages/email.yaml.disabled`.
Claude in the Claude app can't read Proton mail directly; this only gets
important-sender alerts to your phone and the house.

## Phase 6: Claude Desktop / Claude Code controlling the house (optional)

Settings > Devices & services > Add > **Model Context Protocol Server**. Then in
Claude Desktop add Home Assistant as an MCP server (URL
`http://<box-ip>:8123/api/mcp`, with a long-lived access token from your HA
profile). Claude can then see every exposed device and help you build and
debug automations by talking to you.

## Day-to-day

- Morning brief time: Settings > Helpers > Morning brief time.
- Guest mode / vacation mode: toggles in Helpers, pause the presence and brief
  automations.
- After editing YAML: Developer tools > YAML > check configuration, then reload.
