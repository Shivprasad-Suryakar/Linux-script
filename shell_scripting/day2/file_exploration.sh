#! /bin/bash 

echo  " Welcome to the Interactive File Explores: " 
echo " _________________________  " 

while true; do 
	echo -e "\nListening files and directories in: $(pwd)"
	echo " ------------------ " 

	ls -lh | awk 'NR>1 {print $9, $3}' | column -t 

	echo " ----------------------- " 
	echo " Instructions: "
	echo "- Press enter to refresh the list " 
	echo "- Type exit to quit the explorer" 


	read -p "Selection: " user_input 

	if [[ "$user_input" == "exit" ]]; then 
		echo " Exiting Explorer. Happy Coding! "
		break
	fi 
	clear 
done 


