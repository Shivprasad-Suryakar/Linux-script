#!/bin/bash

# --- Part 1: Account Creation ---

# Function to create a user
create_user() {
    read -p "Enter the new username: " new_user
    
    # Check if the username already exists
    # id -u returns 0 if user exists, or an error if they don't
    if id "$new_user" &>/dev/null; then
        echo -e "\e[1;31mError:\e[0m The username '$new_user' already exists. Exiting gracefully."
        exit 1
    fi

    # Prompt for password (using -s for secret/hidden input)
    read -sp "Enter the password for $new_user: " new_password
    echo "" # Add a newline after hidden input

    # Create the user and set the password
    # useradd -m creates a home directory
    sudo useradd -m "$new_user"
    
    # Pipe the password into chpasswd to set it non-interactively
    echo "$new_user:$new_password" | sudo chpasswd

    echo -e "\e[1;32mSuccess!\e[0m User account '$new_user' has been created."
}

# Logic to handle command-line flags
case "$1" in
    -c|--create)
        create_user
        ;;
    *)
        echo "Usage: $0 [-c | --create]"
        exit 1
        ;;
esac
