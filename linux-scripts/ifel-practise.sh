#!/bin/bash

file="systemInfo.sh"

if [ -f  "$file"  ];then
 echo "The $file exist ."
else 
 echo "The $file not exist."
exit.
fi
