# for executing this scirpt sh  help_usage_inf.sh -h
#!/bin/bash

# --- Function: Display Help ---
display_help() {
    echo "Usage: $0 [OPTION]"
    echo "Manage system user accounts efficiently."
    echo ""
    echo "Options:"
    echo "  -c, --create     Create a new user account."
    echo "  -r, --reset      Reset the password of an existing user."
    echo "  -l, --list       List all user accounts and their UIDs."
    echo "  -h, --help       Display this help message and exit."
    echo ""
    echo "Example:"
    echo "  sudo $0 --create"
}

# (Existing functions: create_user, reset_password, list_users go here)

# --- Main Logic: Flag Handling ---
case "$1" in
    -c|--create)
        # Check for root privileges before running sensitive tasks
        if [[ $EUID -ne 0 ]]; then
           echo "Error: This option requires sudo/root privileges."
           exit 1
        fi
        create_user
        ;;
    -r|--reset)
        if [[ $EUID -ne 0 ]]; then
           echo "Error: This option requires sudo/root privileges."
           exit 1
        fi
        reset_password
        ;;
    -l|--list)
        list_users
        ;;
    -h|--help)
        display_help
        ;;
    *)
        # If the user provides an unknown flag or no flag at all
        display_help
        exit 1
        ;;
esac
