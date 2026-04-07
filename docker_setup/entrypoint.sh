#!/bin/bash

# Start Emulator
./docker_setup/start_emu_headless.sh

# Restart ADB as root and wait 2 seconds for the daemon to fully come back online
adb root
sleep 2

# Start socat port forwarding in the background
socat TCP-LISTEN:5556,bind=0.0.0.0,fork TCP:127.0.0.1:5555 &

# Finally, start the python server
python3 -m server.android_server