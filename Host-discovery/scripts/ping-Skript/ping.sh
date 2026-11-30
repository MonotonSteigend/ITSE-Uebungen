#!/bin/bash

# 1. 
if [ -z "$1" ]; then
    echo "Syntax: $0 <Subnetz> (z.B. $0 192.168.0)"
    exit 1
fi


SUBNET=$1

#2. 
for host in {1..254}; do
    IP="$SUBNET.$host"

    if ping -c 1 -W 1 "$IP" &>/dev/null; then
        echo "Host $IP gefunden"
    fi
done