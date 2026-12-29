#!/bin/bash
set +x

if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Config file> <Command and parameters>"
  echo "will result in: kubectl --kubeconfig=\$HOME/.kube/<Config file>.yaml <Command and parameters>"
	exit 1
fi 
set +x

CONFIG_FILE="$1"
shift

kubectl --kubeconfig="$HOME"/.kube/"$CONFIG_FILE".yaml $@
