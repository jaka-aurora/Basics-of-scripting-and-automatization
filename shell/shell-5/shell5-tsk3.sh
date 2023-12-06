#!/bin/bash

show_entries() {
    local path="$@"

    line_num=1

    while IFS=',' read -r manufacturer model year color
    do
        echo "--- Line ${line_num} ---"
        echo "Manufacturer: ${manufacturer}"
        echo "Model: ${model}"
        echo "Year: ${year}"
        echo "Color: ${color}"
        ((line_num++))
    done < ${path}
}

add_entry() {
    local path="$1"

    local new_manufacturer="$2"
    local new_model="$3"
    local new_year="$4"
    local new_color="$5"

    echo "${new_manufacturer},${new_model},${new_year},${new_color}" >> "$path"
    echo "Successfully added a new entry."
}

input() {
    local path="$@"

    while true
    do
    show_entries "$path"

    read -p "Do you wish to add new entries? (yes/no)" decision
    if [[ "${decision}" == 'no' ]]
    then
        echo "Ending the script."
        exit 0
    fi

    read -p "Give manufacturer name: " new_manufacturer
    read -p "Give model: " new_model
    read -p "Give year: " new_year
    read -p "Give color: " new_color

    add_entry "$path" "$new_manufacturer" "$new_model" "$new_year" "$new_color"
    done
}

input "$@"