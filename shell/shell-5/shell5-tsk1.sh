#!/bin/bash

declare -a Animals

while read -p "Please write an animal (write exit to end):" val
do
    if [[ "${val}" == 'exit' ]]
    then
        echo "Ending the input. Here are all your inputs:"
        break
    fi
        echo ${val} >> $HOME/animals.txt
done

cat $HOME/animals.txt