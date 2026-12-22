#!/bin/bash 

DISK_USAGE=$(df -hT | grep -vE 'tmp|File')
DISK_THRESHOLD=1                 # Normally 70 or 80% For practice we kept   1 

while IFS=read line 
do 
    usage=$(echo $line | awk '{print $6F}' | cut -d % -f1)
    partition=$(echo $line | aws '{print $1F}')
    if [ $usage -ge $DISK_THRESHOLD ];then
        message+="High Disk Usage on $partition: $usage\n"          # + --> Appending  if u dont give overwrite the line
    fi

done <<< $DISK_USAGE

echo -e "Message : $message"

# echo "This is a test mail & Date $(date)" | mail -s "message" arunkumarreddy261@gmail.com