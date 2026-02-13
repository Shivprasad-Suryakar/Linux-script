# 
#! /bin/bash 

MENU_FILE="menu.txt" 
declare -A order
total_bill=0

# --- Function: Display Menu ---
display_menu() {
    echo "========= THE HUNGRY BASH MENU ========="
    echo "ID | Item           | Price"
    echo "----------------------------------------"
    while IFS=',' read -r id item price; do
        printf "%-2s | %-14s | Rs. %s\n" "$id" "$item" "$price"
    done < "$MENU_FILE"
    echo "----------------------------------------"
}

# --- Function: Calculate Bill ---
calculate_bill() {
    local item_id=$1
    local quantity=$2
    
    # Extract price from menu.txt using grep and cut
    local price=$(grep "^$item_id," "$MENU_FILE" | cut -d',' -f3)
    local item_total=$((price * quantity))
    total_bill=$((total_bill + item_total))
}

# Main Execution
if [[ ! -f "$MENU_FILE" ]]; then
    echo "Error: Menu file not found!"
    exit 1
fi

display_menu

while true; do
    read -p "Enter Item ID to order (or '0' to finish): " choice
    
    if [[ "$choice" == "0" ]]; then
        break
    fi

    # Validation: Check if ID exists in menu
    if ! grep -q "^$choice," "$MENU_FILE"; then
        echo "Invalid selection! Please choose an ID from the menu."
        continue
    fi

    read -p "Enter Quantity: " qty

    # Validation: Check if quantity is a positive integer
    if [[ ! "$qty" =~ ^[0-9]+$ ]] || [[ "$qty" -le 0 ]]; then
        echo "Invalid quantity! Please enter a positive number."
        continue
    fi

    calculate_bill "$choice" "$qty"
    echo "Item added to cart."
done

echo "========================================"
echo "TOTAL BILL: Rs. $total_bill"
echo "Thank you for dining with The Hungry Bash!"
echo "========================================"
