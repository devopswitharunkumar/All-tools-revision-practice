#!/bin/bash

for i in {1..10}
do 
    echo "$i"
done

# For_loop with List 
for name in sun mon tue             #OR "sun" "mon" "tue"
do 
    echo "Week Day Name is : $name"
done 
# Another Example 
servers=("dev" "qa" "prod")
for server in "${servers[@]}"
do 
    echo "Server Environment is : $server"
done

# For_loop with Numbers 
for ((i=1; i<=5;i++))
do 
    echo "Loop number is $i"
done

for i in {1..5}
do 
    echo "Loop range number is : $i"
done

for i in {1..10..2}
do 
    echo "Loop range number is with gap 2  : $i"
done

# While Loop 

count=1
while [ $count -le 5 ]
do 
    echo "Count is : $count"
    count=$((count+1))
done

unt=1
until [ $unt -gt 5 ]
do 
    echo "Until Count is : $unt"
    unt=$((unt+1))
done

# break
for i in range {1..10}
do 
    if [ $i = 7 ];then 
        echo "Number is $i and break applied"
        break
    fi
    echo "$i"
done

# continue
for i in range {1..5}
do 
    if [ $i = 3 ];then 
        echo "Number is $i and Continue applied"
        continue
    fi
    echo "$i"
done 

# Loop through files
for file in /app/shell_logs/*.log
do  
    if [ -f "$file" ]; then 
        echo "Processing the file : $file"
    else
        echo "file not exist"
    fi
done 
 
# Loop through Command 
for command in $(ls -ld)
do     
    echo "Processing the pod : $command"
done 