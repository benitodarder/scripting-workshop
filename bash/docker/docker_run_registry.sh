#!/bin/bash

if [ "$#" -gt 1 ]; then
	echo "usage: "$0" <Optional: Registry version, defaults to 2.8.3>"
	exit 1
fi 

REGISTRY_VERSION=2.8.3
if [ $# -ne 0 ]; then
  REGISTRY_VERSION=$1
  shift	
fi 

set -x

docker run -d -p 5000:5000 --name registry registry:$REGISTRY_VERSION

if [ $? -ne 0 ]; then
  echo "Name already in use... Starting instead of running..."
  docker start registry
fi
