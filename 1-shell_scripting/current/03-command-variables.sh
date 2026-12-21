#!/bin/bash

current_date=$(date)       #$(date) or ${DATE} or $DATE
echo "Current date is : $current_date"


START_TIME=$(date +%s)
sleep 3
END_TIME=$(date +%s)
TOTAL_TIME=$(($END_TIME-$START_TIME))
echo "Script executed in $TOTAL_TIME seconds"

# RUN : bash 03-command-variables.sh