#!/bin/bash

read -p "Enter new folder path: " dir

mk_folder() {
    if [ -e ${dir} ]
    then
    echo "${dir} already exists. Choose a path to new directory."
    else
        mkdir ${dir}
        echo "${dir} has been created!"
    fi
}
download_image() {
    image_url="https://student.labranet.jamk.fi/~pekkju/script/tux.png"
    curl -o "${dir}/linux-tux.png" "${image_url}"
    if [ $? -eq 0 ]; 
    then
    echo "Image downloaded successfully to ${dir}!"
    else
    echo "Failed to download the image."
    fi
}
change_perm() {
    chmod 700 "${dir}"
    echo "${dir} permissions have changed - only owner has right to it."
    chmod 700 "${dir}/linux-tux.png"
    echo "Image permissions have changed - only owner has right to it."
}
mk_folder
download_image
change_perm