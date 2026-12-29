#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
	echo "usage: "$0" <Config file> <Namespace> <Secret name> <Secret configuration: --from-file, --from-literal...>"
  echo "will result in: kubectl --kubeconfig=\$HOME/.kube/<Config file>.yaml -n <Namespace> create secret generic <Secret name> --save-config --dry-run-client <Secret configuration> -o yaml | kubectl apply -f - "
	exit 1
fi 
set +x

CONFIG_FILE="$1"
shift
NAMESPACE=$1
shift
SECRET_NAME=$1
shift

kubectl --kubeconfig="$HOME"/.kube/"$CONFIG_FILE".yaml create secret generic $SECRET_NAME \
 -n $NAMESPACE \
--save-config \
--dry-run=client \
"$@" \
-o yaml | \
kubectl --kubeconfig="$HOME"/.kube/"$CONFIG_FILE".yaml apply -f -