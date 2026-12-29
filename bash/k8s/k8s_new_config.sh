#!/bin/bash

cat <<EOF > ~/.kube/config
apiVersion: v1
clusters: []
contexts: []
kind: Config
preferences: {}
users: []
EOF
