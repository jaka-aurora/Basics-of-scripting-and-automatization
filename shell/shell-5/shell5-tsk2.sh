#!/bin/bash

path="$@"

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