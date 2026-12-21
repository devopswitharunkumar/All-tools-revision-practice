#!/bin/bash

#Arrays 
fruits=("apple" "banana" "carrot")
echo "1st fruit is : ${fruits[0]}"
echo "2nd fruit is : ${fruits[1]}"
echo "3rd fruit is : ${fruits[2]}"
echo "All fruits   : ${fruits[@]}"
echo "No of elements in the array : ${#fruits[@]}"      #o/p : 3