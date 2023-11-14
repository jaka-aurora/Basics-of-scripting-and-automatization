#!/bin/bash

read -p "File to remove: " filename

if [ -e ${filename} ]
then
    if [ -f ${filename} ]
    then
        if [ -s ${filename} ]
        then
            echo "Error. The file ${filename} is not empty."
        else
        rm ${filename}
        echo "File ${filename} was removed."
        fi
    else
        echo "Error. The ${filename} is not a regular file."
    fi
else
    echo "Error. The ${filename} doesn't exist."
fi