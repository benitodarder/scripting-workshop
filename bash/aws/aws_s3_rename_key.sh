#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Origin bucket name> <Origin key> <Destination bucket name> <Destination key> <Optional arguments as --recursive>"
	exit 1
fi 
set +x

aws_s3_move_key.sh $@

