#!/bin/bash

cat ~/.kube/config | grep '^\s*cluster:' | awk -F ' ' '{print $2}'