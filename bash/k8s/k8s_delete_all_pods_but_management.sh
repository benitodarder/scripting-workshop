#!/usr/bin/env bash

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <sleep time in seconds> [namespace-to-exclude ...]"
  echo "Examples:"
  echo "  $0 15"
  echo "  $0 15 campaigns"
  echo "  $0 15 campaigns hotelbook"
  echo "  $0 15 \"campaigns hotelbook\""
  echo "A sleep time of 0 is valid. May cause service disruption if replicas < 2 and no PDB is set."
  exit 1
fi

SLEEP_TIMEOUT=$1
shift

STATIC_EXCLUSIONS=(
  kube-system
  kube-public
  kube-node-lease
  default
  dynatrace
  argocd
  amazon-guardduty
  amazon-network-flow-monitor
  external-secrets
  karpenter
  keda
  kyverno
  monitoring
  observabilityce
  opencost
  prometheus
  reloader
  twistlock
  kube-ops-view
)

EXCLUSIONS=("${STATIC_EXCLUSIONS[@]}")

# Support both:
#   script.sh 15 abc def
# and
#   script.sh 15 "abc def"
for arg in "$@"
do
  for ns in $arg
  do
    EXCLUSIONS+=("$ns")
  done
done

EXCLUDED_NS="^($(IFS='|'; echo "${EXCLUSIONS[*]}"))$"

echo "Excluded namespaces:"
printf '  - %s\n' "${EXCLUSIONS[@]}"
echo

TOTAL_START=$(date +%s)

kubectl get ns --no-headers -o custom-columns=':metadata.name' \
| grep -Ev "$EXCLUDED_NS" \
| while read -r ns
do
  NS_START=$(date +%s)

  echo "=================================================="
  echo "Namespace: $ns"
  echo "=================================================="

  kubectl delete pod --all -n $ns

  echo "About to sleep for $SLEEP_TIMEOUT seconds..."
  sleep $SLEEP_TIMEOUT
  echo "Slept..."
done

TOTAL_END=$(date +%s)
TOTAL_DURATION=$((TOTAL_END - TOTAL_START))

printf \
  '\nAll namespaces pods deleted in %02d:%02d:%02d (%d seconds)\n' \
  $((TOTAL_DURATION / 3600)) \
  $(((TOTAL_DURATION % 3600) / 60)) \
  $((TOTAL_DURATION % 60)) \
  "$TOTAL_DURATION"
