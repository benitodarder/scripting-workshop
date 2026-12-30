#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <Image name:Version> <Context> <Optional arguments>"
	exit 1
fi 

set +x
IMAGE_NAME=$1
shift
CONTEXT=$1
shift


docker build "$@" -t $IMAGE_NAME $CONTEXT