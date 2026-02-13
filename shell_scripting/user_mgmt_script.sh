# for listing users ./user_mgmt_script.sh -l
# for creatiing uers  ./user_mgmt_script.sh -c 
#!/bin/bash

# --- Function to display help ---
display_help() {
    echo -e "\e[1;36mUsage: sudo $0 [OPTION]\e[0m"
    echo -e "\nOptions:"
    echo -e "  -c, --create     Create a new user account"
    echo -e "  -d, --delete     Delete an existing user account"
    echo -e "  -r, --reset      Reset password for an existing account"
    echo -e "  -l, --list       List all usernames and UIDs"
    echo -e "  -i, --inspect    Display detailed account info (Home, Shell, etc.)"
    echo -e "  -m, --modify     Modify user properties (UID, Shell, etc.)"
    echo -e "  -h, --help       Display this help message"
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
    if [ $? -eq 0 ]; then
        echo -e "\e[0;32mSuccess: User '$username' created.\e[0m"
    else
        echo -e "\e[0;31mError: Failed to create user.\e[0m"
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
    [ $? -eq 0 ] && echo -e "\e[0;32mSuccess: User '$username' deleted.\e[0m"
}

# --- Function to reset password ---
reset_password() {
    read -p "ENTER THE USERNAME FOR RESET: " username
    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' not found.\e[0m"
        exit 1
    fi
    read -sp "Enter NEW password: " password
    echo
    echo "$username:$password" | chpasswd
    [ $? -eq 0 ] && echo -e "\e[0;32mSuccess: Password updated.\e[0m"
}

# --- Function to list users ---
list_users() {
    echo -e "\e[1;34mUSERNAME\tUID\e[0m"
    echo "---------------------------"
    awk -F: '{ printf "%-15s %s\n", $1, $3 }' /etc/passwd
}

# --- Function to inspect a specific user ---
inspect_user() {
    read -p "Enter username to inspect: " username
    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' not found.\e[0m"
        exit 1
    fi
    echo -e "\n\e[1;34m--- Account Details for: $username ---\e[0m"
    getent passwd "$username" | awk -F: '{
        print "Username:       " $1;
        print "User ID (UID):  " $3;
        print "Group ID (GID): " $4;
        print "Home Directory: " $6;
        print "Login Shell:    " $7;
    }'
}

# --- Function to modify user properties ---
modify_user() {
    read -p "Enter username to modify: " username
    if ! id "$username" &>/dev/null; then
        echo -e "\e[0;31mError: User '$username' not found.\e[0m"
        exit 1
    fi
    echo -e "1) Change UID\n2) Change Login Shell\n3) Cancel"
    read -p "Choose an option: " choice
    case $choice in
        1)
            read -p "Enter NEW UID: " new_uid
            usermod -u "$new_uid" "$username" ;;
        2)
            read -p "Enter NEW shell path: " new_shell
            if [ -f "$new_shell" ]; then
                usermod -s "$new_shell" "$username"
            else
                echo -e "\e[0;31mError: Invalid shell path.\e[0m"
                return
            fi ;;
        3) return ;;
        *) echo "Invalid option"; return ;;
    esac
    [ $? -eq 0 ] && echo -e "\e[0;32mUpdate successful.\e[0m"
}

# --- Main Case Logic ---
case "$1" in
    -c|--create)  create_user ;;
    -d|--delete)  delete_user ;;
    -r|--reset)   reset_password ;;
    -l|--list)    list_users ;;
    -i|--inspect) inspect_user ;;
    -m|--modify)  modify_user ;;
    -h|--help)    display_help ;;
    *)            display_help; exit 1 ;;
esac
