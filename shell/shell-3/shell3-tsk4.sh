#!/bin/bash

count_objects() {
    local countval=$( ls -1 "$dir" | wc -l )
    echo "Number of objects in ${dir} is: ${countval}"
}

declare -a DIRS
while read -p "Enter path (write exit to leave): " dir
do
    if [[ "$dir" == 'exit' ]]
    then
        echo "Leaving the script."
        break
    fi
        DIRS+=("$dir")
done
for dir in "${DIRS[@]}"
do
    if [ -e "$dir" ]
    then
        if [ -d "$dir" ]
        then
            count_objects "$dir"
        elif [ -f "$dir" ]
        then
            echo "${dir} is a file. Choose a path to directory."
        else
            echo "${dir} is something else. Choose a path to directory."
        fi
    else
        echo "${dir} doesn't exist."
    fi
done