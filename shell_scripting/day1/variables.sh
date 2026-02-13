#!/bin/bash

# 1. Declaring string variables
project_name="90DaysOfDevOps"
task_type="variable Declaration"

# 2. Declaring numeric variables
day_number=1
minute_spent=45

# 3. Command Substitution (FIXED HERE)
# Use $(...) instead of just (...)
current_user=$(whoami)
current_date=$(date +%F)

# 4. referencing variables
echo "project: $project_name"
echo "Task: $task_type"
echo "--"

# Note the use of $current_user and $current_date
echo "Hello $current_user! Today is $current_date."

readonly OS_TYPE="LINUX"

echo "Operating System: $OS_TYPE"
