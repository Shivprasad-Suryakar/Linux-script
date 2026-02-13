# for executin this script sh  restart_process.sh {PID} 
#!/bin/bash

PROCESS_NAME=$1
MAX_ATTEMPTS=3

# --- Function 1: Check Process ---
check_process() {
    if pgrep "$1" > /dev/null; then
        return 0 # Running
    else
        return 1 # Not running
    fi
}

# --- Function 2: Restart Process with Limit ---
restart_process() {
    local p_name=$1
    local attempt=1

    while [ $attempt -le $MAX_ATTEMPTS ]; do
        echo "[ATTEMPT $attempt] Trying to restart $p_name..."
        
        # Attempt to start the service
        sudo systemctl start "$p_name"
        
        # Wait a few seconds for the service to initialize
        sleep 2
        
        # Check if it's running now
        if check_process "$p_name"; then
            echo "[SUCCESS] $p_name is now up and running!"
            return 0
        fi

        echo "[FAILED] $p_name failed to start."
        ((attempt++))
    done

    echo "[CRITICAL] Max attempts reached. Manual intervention required for $p_name."
    return 1
}

# --- Main Logic ---
if [ -z "$PROCESS_NAME" ]; then
    echo "Usage: $0 <service_name>"
    exit 1
fi

if check_process "$PROCESS_NAME"; then
    PID=$(pgrep "$PROCESS_NAME" | head -n 1)
    echo "[HEALTHY] $PROCESS_NAME is running (PID: $PID)."
else
    echo "[CRITICAL] $PROCESS_NAME is down!"
    restart_process "$PROCESS_NAME"
fi
