# Thread and Matter (when the first Thread device arrives)

Not switched on yet: everything planned so far is Zigbee. The SLZB-MR1's
second radio (Silicon Labs EFR32) is reserved for Thread, and the Matter server
is already in the Docker stack.

When a Thread-only device is bought (for example IKEA's newer range), set up
with Claude:

1. In the SLZB-MR1 dashboard, put the EFR32 radio in Thread (RCP) mode.
2. Add an OpenThread Border Router container to `docker-compose.yml`, pointed
   at that radio over the network. (Home Assistant OS ships this as an add-on;
   in Docker it's a container we run ourselves.)
3. Add the **Thread** and **OpenThread Border Router** integrations in Home
   Assistant; the **Matter** integration is already in the setup guide.
4. Pair Matter devices from the Home Assistant phone app (Settings > Devices >
   Add Matter device), which hands over the Thread credentials.

Matter devices can also be shared with Apple Home or Google Home at the same
time, if Angel or a guest prefers those apps.
