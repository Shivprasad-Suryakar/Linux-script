# CMD FOR EXECUTING THIS SCRIPT : ./delete_user.sh -c
#!/bin/bash

# --- Function to create a user ---
create_user() {
    read -p " ENTER THE NEW USERNAME: " username
    if id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: '$username' already exists!\e[0m"
        exit 1
    fi

    read -sp "Enter the password for $username: " password
    echo
    useradd -m "$username"
    echo "$username:$password" | chpasswd

    if [ $? -eq 0 ]; then
        echo -e "\e[0;32mSuccess: User '$username' has been created.\e[0m"
    else
        echo -e "\e[0;31mError: Failed to create user.\e[0m"
        exit 1
    fi
}

# --- Function to delete a user ---
delete_user() {
    read -p "ENTER THE USERNAME TO DELETE: " username

    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' does not exist!\e[0m"
        exit 1
    fi

    userdel -r "$username"

    if [ $? -eq 0 ]; then
        echo -e "\e[0;32mSuccess: User '$username' has been deleted.\e[0m"
    else
        echo -e "\e[0;31mError: Failed to delete user '$username'.\e[0m"
        exit 1
    fi
}

# --- Case Statement to handle the flags ---
case "$1" in
    -c|--create)
        create_user
        ;;
    -d|--delete)
        delete_user
        ;;
    *)
        echo "Usage: $0 {-c|--create | -d|--delete}"
        exit 1
        ;;
esac
