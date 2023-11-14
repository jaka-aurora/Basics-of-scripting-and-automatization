#!/bin/bash

for path in "$@"; 
do
    if [ -e ${path} ]
    then
        if [ -f ${path} ]
        then
            echo "${path} is a file."
        elif [ -d ${path} ]
        then
            echo "${path} is a directory."
        else
            echo "${path} is something else."
        fi
    else
        echo "${path} doesn't exist."
    fi
done