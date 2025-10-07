#!/bin/bash

# Loop through all items in the current directory
for dir in */; do
    # Check if the item is a directory
    if [ -d "$dir" ]; then
        # Create the untitled.ipynb file if it doesn't already exist
        file_path="${dir}untitled.ipynb"
        if [ ! -f "$file_path" ]; then
            touch "$file_path"
            echo "Created: $file_path"
        else
            echo "Already exists: $file_path"
        fi
    fi
done
