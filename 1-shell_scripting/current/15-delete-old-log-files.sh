#!/bin/bash

source_dir="app/shell_logs"

if [ -d "$source_dir" ];then
    echo "Directory already exists : $source_dir"
else 
    mkdir -p app/shell_logs
    echo "Created new source directory.."
    
fi

# Create a logs files if not exists inside source directory
cd app/shell_logs/
 
echo "within 14 days & other than .log these files should not delete" 
touch -t 202612170123 mongodb.log
touch -t 202612180123 redis.log
touch -t 202612160527 mysql.log
touch -d "2023-01-23 03:45:23" ship.java
touch -t 202602190337 node.yaml

echo "After 14 days these files should be delete" 
touch -t 202609120123 catalogue.log
touch -t 202609120123 cart.log
touch -d "16 days ago" user.log
touch -d "21 days ago" shipping.log
touch -d "2025-11-14 11:25:56" payment.log
touch -d "2023-01-23 03:45:23" dispatch.log 

echo "new log files created.. & currently in log files folder"
Files_to_delete=$(find D:/All_tools_concepts_practice/1-shell_scripting/current/app/shell_logs -type f -mtime +14 -iname "*.log")       
echo "List of files : $Files_to_delete"

while IFS= read -r log_file 
do 
    echo "Deleteing the log file: $log_file"
    if [ -f "$log_file" ];then
        rm -rf "$log_file"
        echo "Log File Deleted Successfully : $log_file"
    else 
        echo "$log_file : file doesn't exists"
    fi
done <<< $Files_to_delete

#or directly u can do below command instead of above code from Files_to_delete
# find app/shell_logs/ -type f -mtime +14 -iname "*.log" -delete