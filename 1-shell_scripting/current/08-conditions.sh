#!/bin/bash 

# Numeric Conditions 
number=100
count=12
marks=75

if [ $number -gt 99 ];then
    echo "number is greater than 99"
fi          # If number is less that 99 then it will not print anything in terminal

if [ $count -lt 99 ];then
    echo "count is less than 99"
else 
    echo "count is greater than 99"
fi


if [ $marks -ge 80 ];then
    echo "Excellent Performance"
elif [ $marks -gt 70 ] ; then 
    echo "Good Marks"
else	
    echo "Need improvement"
fi

# String Conditions 
# =     --> Equals operator 
env="prod"
if [ "$env" = "dev" ]; then             
    echo "Current environment is : $env"
else 
    echo "Other environment which is not default is : $env"
fi

# =     --> Not Equals operator  if [ "$env" != "dev" ]; then


name="kumar"
if [ -z $name ]; then                   #-z - string is empty
    echo "name is empty & no value provided"
elif [ -n $name ]; then                    # -n - string is not empty
    echo "name is not empty & value is : $name"
else   
    echo "not matching defined name value & value is : $name"
fi

# && and || Conditions 
# && Example 
env="qa "
if [ "$env" = "dev" ] || [ "$env" = "prod" ]; then             
    echo "Current environment is : $env"
else 
    echo "Other environment which is not default is : $env"
fi

# || Example 
env="dev"
version=decversion
if [ "$env" = "dev" ] && [ "$version" = "decversion" ]; then             
    echo "Non-production environment is : $env and version is : $version"
else 
    echo "production environment which is not default is : $env"
fi

# File Conditions 
# Check Whether File Exists or not 
if [ -f "07-arrays.sh" ]; then
    echo "Arrays Concept file exists"
else 
    echo "Arrays Concept file Not exists"
fi 

# Check Whether Directory Exists or not 
if [ -d "userdetails" ]; then
    echo "userdetails Dir exists"
else 
    echo "userdetails Dir Not exists"
fi 

# Check Whether file Exists or not and size > 0
if [ -s "07-arrays.sh" ]; then
    echo "07-arrays.sh file exists and has data"
else 
    echo "07-arrays.sh file Not exists and No data"
fi 

# Check whether file is readable/writale/executabe or not 
if [ -r "/app/config.yaml" ]; then
    echo "File is readable"
fi

if [ -w "/app/config.yaml" ]; then
    echo "File is readable"
fi

if [ -x "/app/config.yaml" ]; then
    echo "File is readable"
fi


# Pattern Matching 
file="app.sh"
if [[ $file == *.sh ]]; then
    echo "Script files exists"
else 
    echo "Script files Not Exists"
fi

file="payment-service.yaml"

if [[ "$file" == payment-* ]]; then
    echo "Payment service configuration"
fi