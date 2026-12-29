#!/bin/bash
set -xeuo pipefail

gcloud auth application-default print-access-token >/dev/null && cat  ~/.config/gcloud/application_default_credentials.json
