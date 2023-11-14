#!/bin/bash

read -p "source: " orig

read -p "destination: " dest

cp ${orig} ${dest}
echo "copied the ${orig} to ${dest}!"