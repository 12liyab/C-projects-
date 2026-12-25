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
