#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0" <Image name> <Version> <Repository URL> <Namespace>"
  echo "Will tag and push <Repository URL>/<Namespace>/<Image name>:<Version>"
  
	exit 1
fi 

IMAGE=$1
shift
VERSION=$1
shift
REPOSITORY=$1
shift
NAMESPACE=$1
shift 

set -x

docker build -t $IMAGE:$VERSION .
docker login $REPOSITORY
docker tag $IMAGE:$VERSION $REPOSITORY/$NAMESPACE/$IMAGE:$VERSION
docker push $REPOSITORY/$NAMESPACE/$IMAGE:$VERSION

