#!/bin/bash
# Script asks for directory path
read -p "Enter the directory path: " directory
# Check if the directory exists
if [[ ! -d "$directory" ]]; then
  echo "The directory does not exist. Please check the path and try again."
  exit 1
fi
cd "$directory" || exit
for file in *; do
  if [[ -f "$file" ]]; then
    # check for 
    if [[ "$file" == *_2025-02-01* ]]; then
      # remove the from file
      new_filename="${file//_2025-02-01/}"
      # Rename the file
      mv "$file" "$new_filename"
      echo "Renamed: $file -> $new_filename"
    fi
  fi
done
