#!/bin/bash

count_objects() {
    for path in "$@"
    do
        if [ -d "$path" ]
        then
            local countval=$( ls -1 "$path" | wc -l )
            echo "Number of objects in ${path} directory is: ${countval}"
        else
            echo "${path} is something else. Choose a path to a directory."
        fi
    done
}

declare -a DIRS
while read -p "Enter path to a directory (write exit to leave): " dir
do
    if [[ "$dir" == 'exit' ]]
    then
        echo "Leaving the script."
        break
    fi
        DIRS+=("$dir")
done

count_objects "${DIRS[@]}"