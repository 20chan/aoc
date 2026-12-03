#!/bin/bash

set -ex

ts() {
  npm install --no-save @types/node
}

until [ "$#" == 0 ]; do
  time $1
  shift
done
