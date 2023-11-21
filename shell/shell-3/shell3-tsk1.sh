#!/bin/bash

declare -a ARRAY1
while read -p "Enter value (write exit to leave): " val
do
    if [[ "${val}" == 'exit' ]]
    then
        echo "Leaving the script."
        break
    fi
        ARRAY1+=("${val}")
done

for key in "${!ARRAY1[@]}"
do
    echo "Index: ${key} Value: ${ARRAY1[$key]}"
done