
num1=1
num2=1

sum=$((num1 + num2))

echo " THE SUM of $num1 and $num2 is: $sum" 

echo 

read -p " Enter first number: " user_num1 
read -p " Enter second number: " user_num2 

user_sum=$((user_num1 + user_num2))

echo -e "\e[1;32mResult:\e[0m The total is $user_sum"
