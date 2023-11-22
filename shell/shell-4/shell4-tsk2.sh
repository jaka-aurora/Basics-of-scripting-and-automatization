#!/bin/bash

declare -a random_num
script_tag="randy"

for ((i=0; i<3; i++));
do
    random_num+=(${RANDOM})
    echo "Random number $((i+1)): ${random_num[i]}"
    logger -p user.info -t "$script_tag" "Generated a message for random number $((i+1)): ${random_num[i]}"
done