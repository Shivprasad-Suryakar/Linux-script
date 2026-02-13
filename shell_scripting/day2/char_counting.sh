#!/bin/bash

echo " Welcome to the interactive file explorer! "
echo " _____________________________ "

while true; do
    # Changed -d to -e for the newline to work
    echo -e "\n-- Current directory Contents ---"
    ls -lh | awk 'NR>1 {print $9, "("$5")"}' | column -t
    
    echo -e "\n Part 2: Character Counter "
    echo "(Enter text to count characters. Press Enter on an empty line to finish)"

    # FIXED: Changed : to ;
    while true; do
        read -p " Enter text: " user_text
        
        # Check if the input is empty
        if [[ -z "$user_text" ]]; then
            echo "Finished character counting."
            break
        fi

        # Calculate character count
        count=${#user_text}
        echo "Character Count: $count"
    done

    echo "------------------------------------------"
    read -p "Type 'exit' to quit explorer, or press Enter to refresh: " main_input

    if [[ "$main_input" == "exit" ]]; then
        echo "Exiting Explorer. Goodbye!"
        break
    fi
    clear
done
