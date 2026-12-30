#!/bin/bash

read -p "Ready to delete all docker containers? (yes/*) " INPUT
if [ "$INPUT" != "yes" ]; then
  echo "Aborting..."
else
  docker rm $(docker container ls -a -q)
fi
