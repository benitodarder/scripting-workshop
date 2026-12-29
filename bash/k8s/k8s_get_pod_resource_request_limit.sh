#!/bin/bash

#kubectl get pods -A --no-headers -o custom-columns=":metadata.namespace, :metadata.name" | xargs -n2 sh -c 'echo -n "Namespace:$0 PodName:$1 Requests:"; \
#  kubectl get pod $1 -n $0 -o jsonpath='{.spec.containers[].resources.requests}';echo -n " Limits:"; \
#  kubectl get pod $1 -n $0 -o jsonpath='{.spec.containers[].resources.limits}';echo ""';

kubectl get pods -A -o jsonpath='{range .items[*]}{.metadata.namespace}{","}{.metadata.name}{","}{.spec.containers[].resources.requests.cpu}{","}{.spec.containers[].resources.requests.memory}{","}{.spec.containers[].resources.limits.cpu}{","}{.spec.containers[].resources.limits.memory}{"\n"}{end}'
