#!/bin/bash
country=india
echo "Hello $country"
	
echo "Script name: $0"										#Ex: o/p : arguments.sh
echo "First argument: $1"									#o/p: Arun 
echo "Second argument: $2"									#o/p: DevOps
echo "Third argument: $3"									#o/p: AWS
echo "Total arguments: $#"									#o/p: 3
echo "All arguments: $@"									#o/p : Arun DevOps AWS
echo "Current shell PID: $$"								#o/p: 12345
echo "Random number: $RANDOM"								#o/p : 1234			

# Run : 		bash 01-Hello-world.sh Arun DevOps AWS