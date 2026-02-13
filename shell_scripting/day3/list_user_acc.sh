#!/bin/bash

# --- Function: List Users ---
list_users() {
    echo "--- System User Accounts (Username:UID) ---"
    echo "------------------------------------------"
    
    # /etc/passwd format is Username:x:UID:GID...
    # We use -F':' to tell awk that the separator is a colon
    # We print $1 (Username) and $3 (UID)
    awk -F':' '{ printf "User: %-15s | UID: %s\n", $1, $3 }' /etc/passwd
    
    echo "------------------------------------------"
    # Count the total number of users
    total_users=$(wc -l < /etc/passwd)
    echo "Total accounts found: $total_users"
}

# --- Main Logic (Updated with -l) ---
case "$1" in
    -c|--create)
        # (create_user function code here)
        ;;
    -r|--reset)
        # (reset_password function code here)
        ;;
    -l|--list)
        list_users
        ;;
    *)
        echo "Usage: $0 {--create|-c | --reset|-r | --list|-l}"
        exit 1
        ;;
esac
