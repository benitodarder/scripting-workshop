#!/bin/bash
set +x

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Certificate> <Private key> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
PATH_TO_CERTIFICATE="$1"
shift
PATH_TO_KEY="$1"
shift

aws acm import-certificate --certificate fileb://"$PATH_TO_CERTIFICATE" --private-key fileb://"$PATH_TO_KEY" "$@" $ARG_PROFILE 