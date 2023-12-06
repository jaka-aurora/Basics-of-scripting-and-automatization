#!/bin/bash

while true
do

    read -p "Which Super hero squad memeber do you want to learn about - Molecule Man, Madame Uppercut or Eternal Flame (type exit to quit): " val

    if [ "$val" == "exit" ]
    then
        echo "Bye-Bye!"
        break
    fi

    hero_info=$(jq '.members[] | select(.name == "'"$val"'")' superhero.json)
    if [[ -n "$hero_info" ]]
    then
        echo "Information for $val:" 
        secret_id=$(echo "$hero_info" | jq -r '.secretIdentity')
        powers=$(echo "$hero_info" | jq -r '.powers[]')
        echo "Secret Identity: $secret_identity"
        echo "Powers: $powers"
        echo
    else
        echo "Hero not found. Please try again."
    fi
done