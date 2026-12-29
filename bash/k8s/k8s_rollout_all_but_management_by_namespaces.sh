#!/usr/bin/env bash

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <rollout-timeout-minutes> [namespace-to-exclude ...]"
  echo "Examples:"
  echo "  $0 15"
  echo "  $0 15 campaigns"
  echo "  $0 15 campaigns hotelbook"
  echo "  $0 15 \"campaigns hotelbook\""
  exit 1
fi

ROLL_OUT_TIMEOUT=$1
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

  echo
  echo "=================================================="
  echo "Namespace: $ns"
  echo "=================================================="

  DEPLOYMENTS=$(kubectl get deploy -n "$ns" -o name)

  if [ -z "$DEPLOYMENTS" ]; then
    echo "No deployments found"
    continue
  fi

  echo "Restarting all deployments in namespace ${ns}"

  while read -r deploy
  do
    [ -z "$deploy" ] && continue

    echo "  - $deploy"

    kubectl rollout restart "$deploy" -n "$ns"
  done <<< "$DEPLOYMENTS"

  echo
  echo "Waiting for namespace ${ns} rollouts to complete..."

  while read -r deploy
  do
    [ -z "$deploy" ] && continue

    DEPLOY_START=$(date +%s)

    kubectl rollout status \
      "$deploy" \
      -n "$ns" \
      --timeout="${ROLL_OUT_TIMEOUT}m"

    DEPLOY_END=$(date +%s)
    DEPLOY_DURATION=$((DEPLOY_END - DEPLOY_START))

    printf \
      'Deployment %s rolled out in %02d:%02d (%d seconds)\n' \
      "$deploy" \
      $((DEPLOY_DURATION / 60)) \
      $((DEPLOY_DURATION % 60)) \
      "$DEPLOY_DURATION"

  done <<< "$DEPLOYMENTS"

  NS_END=$(date +%s)
  NS_DURATION=$((NS_END - NS_START))

  printf \
    '\nNamespace %s rolled out in %02d:%02d (%d seconds)\n' \
    "$ns" \
    $((NS_DURATION / 60)) \
    $((NS_DURATION % 60)) \
    "$NS_DURATION"

done

TOTAL_END=$(date +%s)
TOTAL_DURATION=$((TOTAL_END - TOTAL_START))

printf \
  '\nAll namespaces rolled out in %02d:%02d:%02d (%d seconds)\n' \
  $((TOTAL_DURATION / 3600)) \
  $(((TOTAL_DURATION % 3600) / 60)) \
  $((TOTAL_DURATION % 60)) \
  "$TOTAL_DURATION"
