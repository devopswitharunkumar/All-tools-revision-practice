#!/bin/bash

echo "Enter Your Username : " 
read username
echo "Username is : $username" 
echo "Enter Your Password : " 
read -s password                 # OR   read -s -p "Enter password: " password
echo "Password is : $password"         

read -p "Enter Your Environment : " ENVIRONMENT 
echo "Environment is : $ENVIRONMENT" 