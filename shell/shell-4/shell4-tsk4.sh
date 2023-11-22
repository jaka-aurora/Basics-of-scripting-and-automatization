#!/bin/bash

network_information() {
    ip_add=($(ip a | grep -oP 'inet \K(\d+\.){3}\d+'))
    hostn=$(hostname)
    echo "ip address: "${ip_add[@]}""
    echo "hostname: "${hostn}""
}

network_information

script_tag="network-information"
logger -p user.info -t "$script_tag" "Generated IP address and host name."