#!/bin/bash

count_objects() {
    local countval=$(ls -1 | wc -l)
    echo ${countval}
}
count_objects
