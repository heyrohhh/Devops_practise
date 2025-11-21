#!/bin/bash

read -p "Enter Your Name: " name
read -p "Enter file name you want to create: " filename

# Check empty filename
if [[ -z "$filename" ]]; then
  echo "⚠️  Warning: File name should not be empty"
  exit 1
fi

# Create file
touch "$filename"
if [[ $? -eq 0 ]]; then
  echo "✅ File '$filename' created successfully."
else
  echo "❌ Failed to create file."
  exit 1
fi

# Ask for deletion
read -p "Do you want to delete this file? (Y/N): " choice
choice=${choice^^}  # convert to uppercase

if [[ -z "$choice" ]]; then
  echo "⚠️  Warning: Response should not be empty."
elif [[ "$choice" == "Y" ]]; then
  rm -f "$filename"
  echo "🗑️  File deleted successfully."
  exit 0
else
  echo "File retained."
fi

# Ask for edit
read -p "Do you want to open this file for edit? (Y/N): " response
response=${response^^}

if [[ -z "$response" ]]; then
  echo "⚠️  Warning: Response should not be empty."
elif [[ "$response" == "Y" ]]; then
  read -p "Choose editor (1) nano (2) vim: " ops
  case $ops in
    1) nano "$filename" ;;
    2) vim "$filename" ;;
    *) echo "Invalid option, exiting."; exit 0 ;;
  esac
else
  echo "Okay, not opening the file."
fi



