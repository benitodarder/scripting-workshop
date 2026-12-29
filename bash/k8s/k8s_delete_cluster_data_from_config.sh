#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: "$0" <ARN>"
	exit 1
fi 

set -x

kubectl config delete-user $1
kubectl config delete-context $1
kubectl config delete-cluster $1
