#!/bin/bash

#count of objects in a directory

#function count_objects 
#function has a local variable that holds the value
#function prints the value

count_objects() {
    local countval=$(ls -1 | wc -l)
    echo ${countval}
}
count_objects