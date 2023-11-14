#!/bin/bash

read -p "Give a new filename: " file
date=$(date +"%Y-%m-%d")

touch $HOME/${file}-${date}