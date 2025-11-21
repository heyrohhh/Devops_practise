#!/bin/bash

# Functions
user_function() {
    echo "Current user: $(whoami)"
}

Free_memory() {
    echo "Free Memory:"
    df -h
}

Make_folder() {
    echo "Enter folder name:"
    read folder
    mkdir "$folder" && echo "Folder '$folder' created successfully." || echo "Failed to create folder."
}

running_process() {
    echo "Running processes:"
    ps aux
}

apt_sys() {
    echo "Updating system... please wait."
    sudo apt-get update -y
    echo "Upgrading system... please wait."
    sudo apt-get upgrade -y
}

exit_fun() {
    echo "Exiting program..."
    exit 0
}

# Main program
echo "Please enter your name:"
read Name
echo "$Name, Welcome to OBCC"
echo "--------------------------------------------------"

while true; do
echo "Please choose an operation:"
echo "(a) See User"
echo "(b) Free Memory"
echo "(c) Make Folder"
echo "(d) See Running Process"
echo "(e) Update System"
echo "(x) Exit"
read opt

case $opt in
    a|A) user_function ;;
    b|B) Free_memory ;;
    c|C) Make_folder ;;
    d|D) running_process ;;
    e|E) apt_sys ;;
    x|X) exit_fun ;;
    *) echo "Invalid option selected!" ;;
esac
 sleep 2
done

echo "script has finished execution"

