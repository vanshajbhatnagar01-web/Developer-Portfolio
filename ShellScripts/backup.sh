
#!/bin/bash

# Author: Vanshaj Bhatnagar
# Purpose: Create a compressed backup of a folder

# Check whether a folder argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Store the source folder
source_folder="$1"

# Check whether the folder exists
if [ ! -d "$source_folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create the backup directory
backup_directory="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_directory"

# Create a timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

# Create the backup filename
backup_file="$backup_directory/backup_$timestamp.tar.gz"

# Create the compressed backup
tar -czf "$backup_file" "$source_folder"

# Check whether the backup was successful
if [ $? -eq 0 ]; then
    backup_size=$(du -h "$backup_file" | cut -f1)

    echo "Backup created successfully!"
    echo "File: $backup_file"
    echo "Size: $backup_size"

    echo "$timestamp - SUCCESS - $backup_file - $backup_size" >> "$backup_directory/backup.log"
else
    echo "Error: Backup failed."
    echo "$timestamp - FAILED - $source_folder" >> "$backup_directory/backup.log"
    exit 1
fi
