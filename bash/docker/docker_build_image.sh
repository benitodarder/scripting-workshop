#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <Image name> <Version> <Optional arguments>"
	exit 1
fi 

set +x
IMAGE_NAME=$1
shift
VERSION=$1
shift


docker build "$@" -t $IMAGE_NAME:$VERSION .