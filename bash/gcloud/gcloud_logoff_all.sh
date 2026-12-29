#!/bin/bash
set -x pipefail

gcloud auth revoke --all
gcloud auth application-default revoke
gcloud config unset auth/impersonate_service_account
