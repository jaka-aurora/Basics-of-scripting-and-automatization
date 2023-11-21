#!/bin/bash

count_objects() {
    read -p "Enter path: " dir
    if [ -e ${dir} ]
    then
        if [ -f ${dir} ]
        then
            echo "${dir} is a file. Choose a path to directory."
        elif [ -d ${dir} ]
        then
            local countval=$( ls -1 "$dir" | wc -l )
            echo "Number of objects is: ${countval}"
        else
            echo "${dir} is something else. Choose a path to directory."
        fi
    else
        echo "${dir} doesn't exist."
    fi
}
count_objects