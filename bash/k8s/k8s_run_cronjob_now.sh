#!/usr/bin/env bash

set -euo pipefail

if [ $# -ne 2 ]; then
    echo "Usage: $0 <namespace> <cronjob-name>"
    echo "Example:"
    echo "  $0 talkdesk talkdesk-actualizar-survey-agent-disconected"
    exit 1
fi

NAMESPACE="$1"
CRONJOB="$2"
TIMESTAMP="$(date +%s)"
JOB_NAME="${CRONJOB}-manual-${TIMESTAMP}"

echo "Namespace : ${NAMESPACE}"
echo "CronJob   : ${CRONJOB}"
echo "Job       : ${JOB_NAME}"
echo

echo "Creating job..."
kubectl -n "${NAMESPACE}" create job \
    --from="cronjob/${CRONJOB}" \
    "${JOB_NAME}"

echo
echo "Waiting for pod creation..."

POD_NAME=""

for i in $(seq 1 30); do
    POD_NAME=$(kubectl -n "${NAMESPACE}" get pods \
        -l "job-name=${JOB_NAME}" \
        -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || true)

    if [ -n "${POD_NAME}" ]; then
        break
    fi

    sleep 2
done

if [ -z "${POD_NAME}" ]; then
    echo "ERROR: No pod created for job ${JOB_NAME}"
    echo
    kubectl -n "${NAMESPACE}" describe job "${JOB_NAME}"
    exit 1
fi

echo "Pod: ${POD_NAME}"
echo

echo "===== JOB ====="
kubectl -n "${NAMESPACE}" get job "${JOB_NAME}"
echo

echo "===== POD ====="
kubectl -n "${NAMESPACE}" get pod "${POD_NAME}"
echo

echo "===== POD EVENTS ====="
kubectl -n "${NAMESPACE}" describe pod "${POD_NAME}"
echo

echo "===== LOGS (Ctrl+C to stop following) ====="
kubectl -n "${NAMESPACE}" logs -f "${POD_NAME}"
