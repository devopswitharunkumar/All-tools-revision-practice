#!/bin/bash

source_dir="app/logs/"           # or full path D:\All_tools_concepts_practice\1-shell_scripting\current\app/logs

if [ -d "$source_dir" ];then
    echo "Source Dir Exists"
else
    mkdir -p app/logs
    echo "Logs Dir Created newly"
fi

# Create a logs files if not exists 
cd app/logs
pwd 

echo "within 14 days these files should not delete" 
touch -t 202612170123 mongodb.log
touch -t 202612180123 redis.log
touch -t 202612160527 mysql.log

echo "After 14 days these files should be delete" 
touch -t 202609120123 catalogue.log
touch -t 202609120123 cart.log
touch -d "16 days ago" user.log
touch -d "21 days ago" shipping.log
touch -d "2025-11-14 11:25:56" payment.log
touch -d "2023-01-23 03:45:23" dispatch.log 

echo "Log files created"
Files_to_delete=$(find /d/All_tools_concepts_practice/1-shell_scripting/current/app/logs/ -type f -name "*.log" -mtime +14)
echo "$Files_to_delete"

while IFS= read -r log_file
do 
    echo "Deleting Log File : $log_file"
    if [ -f "$log_file" ]; then
        rm -rf "$log_file"
        echo "Log File Deleted Successfully : $log_file"
    else 
        echo "File Not Exist : $log_file"
    fi
done <<< $Files_to_delete