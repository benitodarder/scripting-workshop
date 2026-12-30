#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 

aws ec2  describe-key-pairs $ARG_PROFILE --query 'KeyPairs[].[KeyPairId, KeyName]'