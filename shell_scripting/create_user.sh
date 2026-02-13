# command for executing this script  ./manager_users.sh -c
create_user() {
	read -p " ENTER THE NEW USERNAME: " username 

	#check if already exists or not 
	if id "$username" &>/dev/null; then 
		echo -e "/e[0;31mError: '$username' already exists!/e[0m"
		exit 1
	fi
#prompt for password 
read -sp "Enter the password for $username: " password 
echo 

#create the user
## -m creates the home directory 
useradd -m "$username" 
#set the password
echo "$username:$password" | chpasswd 
if
	[ $? -eq 0 ]; then
	echo -e "\e[0;32mSuccess: User '$username' has been created.\e[0m"
else
	echo -e "\e[0;31mError: Failed to create user.\e[0m"
	exit 1
fi 
}
# Handle flags
case "$1" in
    -c|--create)
        create_user
        ;;
    *)
        echo "Usage: $0 {-c|--create}"
        exit 1
        ;;
esac

