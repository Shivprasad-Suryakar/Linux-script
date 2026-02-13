#! /bin/bash 
#
touch file1.txt 

echo " __ Listing files using wildcards -- " 

echo "1. ALL .txt files in the current directory:" 
ls *.txt

# 2. Using the '?' wildcard (matches exactly one character)
# This will find file1.txt and file2.txt, but NOT notes.txt
echo -e "\n2. Files matching 'file?.txt':"
ls file?.txt

# 3. Using wildcards with a variable
extension="sh"
echo -e "\n3. Listing all .$extension files:"
ls *."$extension" 
