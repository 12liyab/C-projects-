#!/bin/bash
# Ask for a name and greet the user
echo "What is your name?"
read user_name
echo "Hello, $user_name!"


#Variables and Command Output
#!/bin/bash

app_name="MyProject"
current_date=$(date +%Y-%m-%d)

echo "Building $app_name on $current_date"


#Conditional Statements (if /else )
#!/bin/bash

file="notes.txt"

if [ -f "$file" ]; then
    echo "$file exists!"
else
    echo "$file not found. Creating it now..."
    touch "$file"
fi

# Loops (for & while)
#!/bin/bash

# Loop through all .txt files in the current folder
for item in *.txt; do
    echo "Processing: $item"
done

# Count from 1 to 3
count=1
while [ $count -le 3 ]; do
    echo "Attempt #$count"
    ((count++))
done


#Functions 
#!/bin/bash

greet_user() {
    local name=$1  # $1 is the first argument passed to the function
    echo "Welcome back, $name!"
}

greet_user "Alex"
greet_user "Sam"


 #Practical Mini-Script: Simple Backup
#!/bin/bash

source_dir="./my_folder"
backup_dir="./backup_$(date +%Y%m%d)"

if [ -d "$source_dir" ]; then
    cp -r "$source_dir" "$backup_dir"
    echo "Backup saved to $backup_dir"
else
    echo "Error: $source_dir does not exist."
fi



#backup.sh
#Complete Starter Example
#!/usr/bin/env bash
set -euo pipefail

# Variables (no spaces around '=')
BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H%M")

# Function
log_message() {
    echo "[$TIMESTAMP] $1"
}

# Conditional check (-d checks if directory exists)
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    log_message "Created $BACKUP_DIR"
fi

# Loop over all .txt files in current folder
for file in *.txt; do
    # Skip if no .txt files match
    [ -e "$file" ] || continue
    cp "$file" "$BACKUP_DIR/${file}.bak"
    log_message "Backed up $file"
done

#How to Run It
#Make it executable: chmod +x backup.sh
#Execute it: ./backup.sh (or run directly without chmod via bash backup.sh)

#New Shell Scripts
#Copy_html
#!/bin/bash
cp -u *.html ..
#Bring me home command 
#!/bin/bash
cd ~
#List Files
#!/bin/bash
ls -l
#List More Files 
#!/bin/bash
ls -al
#first directory 
#!/bin/bash
mkdir /tmp/my_first_directory/
#MovethatFile
#!/bin/bash
mv /tmp/betty /tmp/my_first_directory/betty
#First Delete
#!/bin/bash
rm /tmp/my_first_directory/betty
#First dir delete
#!/bin/bash
rm -rf /tmp/my_first_directory


#Shell Permission
#!/bin/bash
su betty

#Who am I 
#!/bin/bash
whoami

#-mirror_permissions
#!/bin/bash
chmod --reference=olleh hello

#directories_permissions
#!/bin/bash
chmod -R +111 */


#!/bin/bash
mkdir -m 751 my_dir
