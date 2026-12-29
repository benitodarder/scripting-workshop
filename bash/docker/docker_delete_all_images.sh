#!/bin/bash

read -p "Ready to delete all docker images? (yes/*) " INPUT
if [ "$INPUT" != "yes" ]; then
  echo "Aborting..."
else
  docker rmi -f $(docker images -q)
fi
