#!/bin/bash

RANGE=$1

is_alive_ping() {
   ping -c 1 -W 1 $1 > /dev/null 2>&1
   [ $? -eq 0 ] && echo "Host $1 is UP"
}
for ip in "$RANGE".{1..254}
do
   is_alive_ping $ip &
done
wait
