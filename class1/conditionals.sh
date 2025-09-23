#!/bin/bash

# Conditional 1
# value=3

# if [ "$value" -gt 5 ]; then
#     echo "The value is greater than 5."
# else
#     echo "The value is 5 or less."
# fi

# Conditional 2
# echo "Enter a number:"
# read number

# if [ $((number % 2)) -eq 0 ]; then
#     echo "$number is even."
# else
#     echo "$number is odd."
# fi

#Conditional 3
echo "Enter a filename:"
read filename

if [ -e "$filename" ]; then
    echo "File '$filename' exists."
else
    echo "File '$filename' does not exist."
fi

