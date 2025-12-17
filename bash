#!/bin/bash
# start.sh

# Start SSH
service ssh start

# Start web terminal
ttyd -p 10000 -c user:password123 bash &

# Keep container running
tail -f /dev/null
