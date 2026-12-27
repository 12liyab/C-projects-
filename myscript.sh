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
