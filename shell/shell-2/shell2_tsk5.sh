#!/bin/bash

while true
do
    read -p "Choose an operation (-, +, *, /, exit): " op

    if [ "$op" = "exit" ]
    then
        break
    fi

    if [[ "$op" =~ [-+*/] ]]; 
    then
        read -p "Give two numbers separated by space: " n1 n2

        case "$op" in
            -)
                result=$((n1-n2))
                echo "Result of subtraction is $result"
                ;;
            +)
                result=$((n1+n2))
                echo "Result of addition is $result"
                ;;
            /)
                result=$(echo "scale=2; $n1 / $n2" | bc)
                echo "Result of division is $result"
                ;;
            *)
                result=$((n1*n2))
                echo "Result of multiplication is $result"
                ;;
        esac
    else
        echo "Invalid operation. Please enter +, -, *, /, or exit."
    fi
done
