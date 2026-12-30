#!/bin/bash


if [ "$#" -ne 1 ]; then
	echo "usage: "$0" <Context id.>"
	echo "Currently using:"
	kubectl config current-context
	exit 1
fi 

set -x

CONTEXT=$1
shift

kubectl config use-context $CONTEXT
