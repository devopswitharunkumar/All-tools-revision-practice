#!/bin/bash 

File="userdetails/details.txt"

if [ -d "$File" ];then
    echo "dir already exists"
else 
    mkdir -p userdetails
    echo "dir created"
    echo "Arun:PASS1:1" > "$File"
    echo "Ravi:PASS2:2" >> "$File"
    echo "Kumar:PASS3:3" >> "$File"
    cat details.txt 
fi 

while IFS=":" read -r username password user_id
do 
    echo "User_name": $username
    echo "Password": $password
    echo "User_ID": $user_id
done < "$File"

#  ":"      --> deleimeter -- which seperate the content 