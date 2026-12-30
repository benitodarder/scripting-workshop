#!/bin/bash

if [ "$#" -ne 0 ]; then
	echo "usage: "$0".sh"
	exit 1
fi 
set -x  

sudo systemctl restart systemd-resolved
