# for executin this script sh pass_reset.sh -r
#!/bin/bash

# --- Function: Reset Password ---
reset_password() {
    read -p "Enter the username to reset password: " target_user
    
    # Check if the username exists
    if ! id "$target_user" &>/dev/null; then
        echo -e "\e[1;31mError:\e[0m User '$target_user' does not exist. Cannot reset password."
        exit 1
    fi

    # Prompt for new password securely
    read -sp "Enter the new password for $target_user: " new_password
    echo "" # Add a newline

    # Reset the password using chpasswd
    echo "$target_user:$new_password" | sudo chpasswd

    if [ $? -eq 0 ]; then
        echo -e "\e[1;32mSuccess!\e[0m Password for '$target_user' has been updated."
        # Note: In a real scenario, you wouldn't print the plain text password for security
        # but following your requirement:
        echo "Updated password: $new_password"
    else
        echo "An error occurred while updating the password."
    fi
}

# --- Main Logic to handle flags ---
case "$1" in
    -c|--create)
        # Assuming you kept the create_user function from earlier
        create_user 
        ;;
    -r|--reset)
        reset_password
        ;;
    *)
        echo "Usage: $0 {--create|-c | --reset|-r}"
        exit 1
        ;;
esac
