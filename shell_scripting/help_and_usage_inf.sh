# CMD FOR EXECUTING THIS SCRIPT ./help_and_usage_inf.sh -c
#!/bin/bash

# --- Function to display help ---
display_help() {
    echo -e "\e[1;36mUsage: $0 [OPTION]\e[0m"
    echo -e "\nOptions:"
    echo -e "  -c, --create     Create a new user account"
    echo -e "  -d, --delete     Delete an existing user account"
    echo -e "  -r, --reset      Reset password for an existing account"
    echo -e "  -l, --list       List all user accounts and UIDs"
    echo -e "  -h, --help       Display this help message"
    echo -e "\nExample: sudo $0 --create"
}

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
    [ $? -eq 0 ] && echo -e "\e[0;32mSuccess: User '$username' created.\e[0m" || exit 1
}

# --- Function to delete a user ---
delete_user() {
    read -p "ENTER THE USERNAME TO DELETE: " username
    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' does not exist!\e[0m"
        exit 1
    fi
    userdel -r "$username"
    [ $? -eq 0 ] && echo -e "\e[0;32mSuccess: User '$username' deleted.\e[0m" || exit 1
}

# --- Function to reset password ---
reset_password() {
    read -p "ENTER THE USERNAME FOR RESET: " username
    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' does not exist!\e[0m"
        exit 1
    fi
    read -sp "Enter the NEW password: " password
    echo
    echo "$username:$password" | chpasswd
    [ $? -eq 0 ] && echo -e "\e[0;32mSuccess: Password updated.\e[0m" || exit 1
}

# --- Function to list users ---
list_users() {
    echo -e "\e[1;34mUSERNAME\tUID\e[0m"
    awk -F: '{ printf "%-15s %s\n", $1, $3 }' /etc/passwd
}

# --- Main Logic (Case Statement) ---
case "$1" in
    -c|--create) create_user ;;
    -d|--delete) delete_user ;;
    -r|--reset)  reset_password ;;
    -l|--list)   list_users ;;
    -h|--help)   display_help ;;
    *)           display_help; exit 1 ;;
esac
