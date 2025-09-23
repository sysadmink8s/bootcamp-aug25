#!/bin/bash

# 1 -> Defining variables
# a=14
# b=asdf
# c=123asdf

# echo $a
# echo $b
# echo $c

# echo "a=$a b=$b c=$c"
# echo 'a=$a b=$b c=$c' 

# 2 -> User input
# echo "Enter your name:"
# read name
# echo "Hello, $name!"

# 3 -> Command line arguments
# Ctrl + } -> comment multiple lines
# usage -> ./variables.sh arg1 arg2 arg3 ...
echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "All arguments: $@"
echo "Number of arguments: $#"
echo "PID of the currently running shell: $$"
echo "Last command exit status: $?" # exit code 0 -> success, non-zero -> failure
exit 1
echo "Last command exit status: $?" # This line won’t execute, since exit 1 stops the script before it.


