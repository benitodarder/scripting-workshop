#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)" || exit 1

set -x

NAMESPACES=$(bash "$SCRIPT_DIR/k8s_get_namespace_with_evicted.sh") || exit $?
for NAMESPACE in $NAMESPACES; do
	bash "$SCRIPT_DIR/k8s_delete_evicted_from_namespace.sh" "$NAMESPACE" || exit $?
done
