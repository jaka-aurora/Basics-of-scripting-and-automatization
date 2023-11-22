#!bin/bash

read -p "Please provide a URL:" url

reply=$(ping -c 1 "$url" 2>/dev/null)

if [ ${?} -eq 0 ]
then
    echo "Ping to "${url}" was successful."
    echo "${reply}"
    exit 0
else 
    echo "Cannot ping "${url}". Please check the url."
    exit 1
fi