#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0" <Listener port> <target port>"
	exit 1
fi 

LISTENER_PORT=$1
shift
TARGET_PORT=$1
shift

MINIKUBE_STATUS=running
minikube status
if [ $? -ne 0 ]; then
  echo "Starting minikube..." 
  minikube start
  MINIKUBE_STATUS=started
else
  echo "minikube already running..."
fi

set -x
docker run --rm -it --network=host alpine ash -c "apk add socat && socat TCP-LISTEN:$LISTENER_PORT,reuseaddr,fork TCP:$(minikube ip):$TARGET_PORT"
set +x

if [ $MINIKUBE_STATUS == "started" ]; then
  echo "Stopping minikube coz we started it..."
  minikube stop
fi
