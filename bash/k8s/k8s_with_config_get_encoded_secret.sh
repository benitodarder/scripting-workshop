#!/bin/bash

if [ "$#" -ne 3 ]; then
	echo "usage: "$0" <Config file> <Namespace> <Secret name>"
  echo "will result in: kubectl --kubeconfig=\$HOME/.kube/<Config file>.yaml -n <Namespace> get secret <Secret name> -o jsonpath='{.data}' "
	exit 1
fi 
set -x

CONFIG_FILE="$1"
shift
NAMESPACE=$1
shift
SECRET_NAME=$1
shift

kubectl --kubeconfig="$HOME"/.kube/"$CONFIG_FILE".yaml -n $NAMESPACE  get secret $SECRET_NAME -o jsonpath='{.data}'
