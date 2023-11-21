#!/bin/bash

minus(){
    result=$((${1}-${2}))
    echo "Result of subtraction is $result"
}

plus(){
    result=$((${1}+${2}))
    echo "Result of addition is $result"
}

division(){
    result=$(echo "scale=2; ${1} / ${2}" | bc)
    echo "Result of division is $result"
}

multiply(){
    result=$((${1}*${2}))
    echo "Result of multiplication is $result"
}

while true
do
    read -p "Choose an operation (-, +, *, /, exit): " op

    if [ "$op" = "exit" ]
    then
        break
    elif [[ "$op" =~ [-+*/] ]]; 
    then
        read -p "Give two numbers separated by space: " n1 n2
        case "$op" in
            -) minus "$n1" "$n2" ;;
                
            +) plus "$n1" "$n2" ;;
                
            /) division "$n1" "$n2" ;;
                
            *) multiply "$n1" "$n2" ;;
        esac
    else
        echo "Invalid operation. Please enter +, -, *, /, or exit."
    fi
done