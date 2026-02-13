# CMD FOR Executing this script  sh    monitor_process.sh [PID]

#!/bin/bash

PROCESS_NAME=$1

# 1. FIXED: Changed -Z to lowercase -z
if [ -z "$PROCESS_NAME" ]; then
    echo "ERROR: No process name provided."
    echo "Usage: $0 <process_name>"
    exit 1
fi

echo "------- Monitoring Process: $PROCESS_NAME ---"

# 2. FIXED: Corrected the PID assignment and the echo logic
if pgrep "$PROCESS_NAME" > /dev/null; then
    # Grab the actual PID
    PID=$(pgrep "$PROCESS_NAME" | head -n 1)
    echo "[HEALTHY] Process '$PROCESS_NAME' is running with PID: $PID"
else
    echo "[CRITICAL] Process '$PROCESS_NAME' is NOT running!"
fi
