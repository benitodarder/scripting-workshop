#!/bin/bash

if [ "$#" -ne 3 ]; then
	echo "usage: "$0" <Config file> <Namespace> <Pod>"
  echo "will result in: kubectl --kubeconfig=\$HOME/.kube/<Config file>.yaml exec n <Namespace> --stdin --tty <Pod> -- /bin/bash "
	exit 1
fi 
set -x

CONFIG_FILE="$1"
shift
NAMESPACE=$1
shift
POD=$1
shift

kubectl --kubeconfig="$HOME"/.kube/"$CONFIG_FILE".yaml exec -n $NAMESPACE --stdin --tty $POD -- /bin/bash 
