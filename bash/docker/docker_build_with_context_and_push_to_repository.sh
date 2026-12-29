#!/bin/bash
set +x

if [ "$#" -lt 4 ]; then
	echo "usage: "$0" <Image name and version> <Context> <Repository URL> <Namespace> <Optional arguments to docker build>"
  echo "Will tag and push <Repository URL>/<Namespace>/<Image name and version>"
  
	exit 1
fi 

IMAGE_NAME=$1
shift
CONTEXT=$1
shift
REPOSITORY=$1
shift
NAMESPACE=$1
shift 

set +x

docker build "$@" -t $IMAGE_NAME $CONTEXT
docker login $REPOSITORY
docker tag $IMAGE_NAME $REPOSITORY/$NAMESPACE/$IMAGE_NAME
docker push $REPOSITORY/$NAMESPACE/$IMAGE_NAME

