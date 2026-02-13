# for executing this scipt sh  process_existence_check.sh {PID} 
#!/bin/bash

# --- Task: Process Monitoring Function ---

# The Function definition
check_process() {
    local p_name=$1
    
    # pgrep returns 0 if found, 1 if not
    if pgrep "$p_name" > /dev/null; then
        # Capture the first PID found
        local pid=$(pgrep "$p_name" | head -n 1)
        echo "[HEALTHY] Process '$p_name' is active (PID: $pid)."
        return 0
    else
        echo "[CRITICAL] Process '$p_name' is NOT running."
        return 1
    fi
}

# --- Main Logic ---

# 1. Capture and check the command line argument
PROCESS_NAME=$1

if [ -z "$PROCESS_NAME" ]; then
    echo "ERROR: No process name provided."
    echo "Usage: $0 <process_name>"
    exit 1
fi

# 2. Call the function
check_process "$PROCESS_NAME"
