#!/bin/bash

read -p "Name the program you wish to install:" name

sudo apt install "$name"

if [ ${?} -eq 0 ]
then
    echo "Installation of "${name}" was successful."
    exit 0
else 
    echo "Cannot install "${name}". Check error message."
    exit 111
fi