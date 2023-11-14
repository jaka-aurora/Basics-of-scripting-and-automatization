#!/bin/bash

read -p "Enter the username to create: " username

if id -u ${username} >/dev/null 2>&1
then
    echo "Error: User ${username} already exists."
else
    sudo useradd -m -d "/home/$username" -s /bin/bash ${username}
    echo "User ${username} created successfully."
fi