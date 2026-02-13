#!/bin/bash

LOG_FILE="Linux_2k.log"

if [[ ! -f "$LOG_FILE" ]]; then
    echo "Error: $LOG_FILE not found."
    exit 1
fi

echo -e "\e[1;33m--- Extracting ERROR and WARNING logs ---\e[0m"

# -E enables Extended Regex to use the pipe | (OR) operator
grep -E "ERROR|WARNING" "$LOG_FILE"

echo -e "\e[1;33m--- End of Logs ---\e[0m"
