# #!/bin/bash
# # NAME=""
# # WISHES="Good Evening"

# USAGE(){
#     echo "Usage : $(basename "$0") [ -n name ] [ -w wishes ] [ -h ]"
# 	echo ""
# 	echo "Options:"
# 	echo "-n 	specify the name (mandatory)"
# 	echo "-w 	specify the wish (Optional)"
# 	echo "-h 	Display the help"
# }
# while getopts ":n:w:h" anyvariablename
# do
# 	case $anyvariablename in
# 		n) NAME="$OPTARG" ;;
# 		w) WISHES="$OPTARG" ;;
# 		h) USAGE 
# 			exit  1 ;;
# 		:)	echo "ERROR : -$OPTARG requires a value"
# 			USAGE
# 			exit 1 ;; 
# 		\?)	echo "ERROR : invalid option -$OPTARG "
# 			USAGE
# 			exit 1 ;; 
# 	esac
# done 

# if [ -z "$NAME" ];then
# 	echo "ERROR  : -n is mandatory"
# 	USAGE
# 	exit 1 
# fi 

# echo "HI $NAME, $WISHES"



Name=""
Wishes="Good Evening"

usage() {
	echo "$(basename $0) [-n Name] [-w Wishes] [-h help]"
	echo "------------------------------------------------"
	echo "Options :"
	echo "-n 	Specify the Name (Mandatory)"
	echo "-w    Specify the Wishes (Optional)"
	echo "-h 	Help"
}

while getopts ":n:w:h" details
do
	case $details in 
	n)Name=$OPTARG;;
	w)Wishes=$OPTARG;;
	h)usage	
		exit 0 ;;
	:) echo "ERROR : -$OPTARG requires a value"
		usage
		exit 1;;
	\?) echo "ERROR : Invalid Option -$OPTARG"
		usage
		exit 1;;
	esac
done

if [ -z $Name ];then
	echo "Name is Empty Please provide"
	usage
    exit 1
fi

echo "Hi $Name $Wishes"