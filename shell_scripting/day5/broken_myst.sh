#!/bin/bash

# ==========================================================
# Script Name: mystery.sh (Identified: ROT13 Translator)
# Objective:   Encrypts or decrypts text using the ROT13 
#              substitution cipher.
# Logic:       Since there are 26 letters in the alphabet, 
#              shifting by 13 twice returns the original text.
# ==========================================================

# 1. Capture the input from the command line argument
input_text="$1"

# 2. Check if the user actually provided text
if [ -z "$input_text" ]; then
    echo "Usage: $0 'text_to_transform'"
    exit 1
fi

# 3. Perform the ROT13 transformation
# 'tr' (translate) maps the first set of characters to the second
output_text=$(echo "$input_text" | tr 'A-Za-z' 'N-ZA-Mn-za-m')

# 4. Display the results
echo "Original Input:  $input_text"
echo "ROT13 Output:    $output_text"
