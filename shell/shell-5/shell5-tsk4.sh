#!/bin/bash

change_config() {
    local port="$1"
    local new_index="$2"

    sed -i "s/\(listen[[:space:]]\+\)\(\[::\]:[0-9]\+\|[0-9]\+\)/\1$port/g" example.conf
    sed -i "s/\(index[[:space:]]\+\)\([[:alnum:]._-]\+\)/\1$new_index/g" example.conf

    echo "Configuration updated successfully."
}

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <new_port> <new_index>"
    exit 1
fi

# Assign command line arguments to variables
new_port="$1"
new_index="$2"

# Call the function to change the configuration
change_config "$new_port" "$new_index"