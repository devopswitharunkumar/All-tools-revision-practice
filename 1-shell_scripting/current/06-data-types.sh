#!/bin/bash

# String data type
name=Arun               
echo "Name is : $name"

# Numeric data type
NUMBER1=$1              #OR value  10
NUMBER2=$2              #OR value  2
NUMBER3=werty
NUMBER4=ghjkl

echo "Total amount is  $(($NUMBER1+$NUMBER2))"    #o/p: 12
echo "Total amount is  $(($NUMBER1 + $NUMBER3))"    #o/p: 10
echo "Total amount is  $(($NUMBER3 + $NUMBER4))"    #o/p: 0

# werty & ghjkl   -- considered as 0

# Float/dynamic data type
# NUM1=10.5
# NUM2=20.6
# result=$(echo "$a + $b" | bc)
# echo "$result"                    #o/p: 31.1

# Boolean data type 
is_running=true
if $is_running; then
	echo "Application is running"
fi

# Arguments 
echo "                      "
echo "====> Types of Arguments <===="
echo "Script/file name : $0"
echo "First Argument : $1"
echo "Second Argument : $2"
echo "Third Argument : $3"

echo "no of args passed : $#"
echo "All args passed : $@"
echo "exit status : $?"
echo "Current shell PID : $$"
echo "Random number: $RANDOM"

# RUN : bash 06-data-types.sh 10 2 werty ghjkl