#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Certificate> <Certificate chain> <Private key> <Path to tags JSON file> <Optional arguments>"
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
PATH_TO_CERTIFICATE_CHAIN="$1"
shift
PATH_TO_KEY="$1"
shift
PATH_TO_TAGS="$1"
shift 

aws acm import-certificate --certificate fileb://"$PATH_TO_CERTIFICATE" --private-key fileb://"$PATH_TO_KEY" --tags file://"$PATH_TO_TAGS" --certificate-chain fileb://"$PATH_TO_CERTIFICATE_CHAIN" "$@"  $ARG_PROFILE 