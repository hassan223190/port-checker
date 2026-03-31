#!/bin/bash

echo "Enter IP address:"
read ip

echo "Enter Port number:"
read port

nc -z -w20 $ip $port 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Port $port on $ip OPEN."
else
    echo "Port $port on $ip CLOSED."
fi
