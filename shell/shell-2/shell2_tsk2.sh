#!/bin/bash

filename="/etc/hosts"

if [ -e ${filename} ]
then
    echo "${filename} available"
    if [ -w ${filename} ]
    then
        echo "You have the permission to write to ${filename}"
    else
        echo "You don't have the permission to write to ${filename}"
    fi
else
    echo "Error. ${filename} doesn't exist."
fi