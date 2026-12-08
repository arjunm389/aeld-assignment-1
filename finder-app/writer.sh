#!/bin/bash
# Line 1 says "run this file with bash"

# 1. Check the arguments
if [ $# -lt 2 ]; then
    echo "Error: two arguments required: <writefile> <writestr>"
    exit 1
fi

# 2. Give the arguments readable names
writefile=$1
writestr=$2

# 3. Create the parent directory
mkdir -p "$(dirname "$writefile")"

# 4. Write the string into the file
echo "$writestr" > "$writefile"

# 5. Check that it worked
if [ $? -ne 0 ]; then
    echo "Error: could not create $writefile"
    exit 1
fi