#!/bin/bash
PUB_KEY="$*"
mkdir -p -m 700 ~/.ssh
cd ~/.ssh
if [ ! -f authorized_keys ]
then
  touch authorized_keys
  chmod 600 authorized_keys
fi
if [[ ! "$(cat authorized_keys)" = *${PUB_KEY}* ]] 
then 
  echo ${PUB_KEY} >> authorized_keys 
fi