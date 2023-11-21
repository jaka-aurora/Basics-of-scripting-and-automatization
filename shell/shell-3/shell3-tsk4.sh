#!/bin/bash

count_objects() {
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
            if [ -f "$dir" ]
            then
            echo "${dir} is a file. Choose a path to directory."
            elif [ -d "$dir" ]
            then
            local countval=$( ls -1 "$dir" | wc -l )
            echo "Number of objects in ${dir} is: ${countval}"
            else
            echo "${dir} is something else. Choose a path to directory."
            fi
        else
            echo "${dir} doesn't exist."
        fi
    done
}
count_objects