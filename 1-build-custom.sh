#!/bin/sh

set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <version>"
  exit 1
fi

VERSION=$1

docker build -t pietervincken/votes-vote:$VERSION --platform=linux/amd64 -f vote/Dockerfile vote/
docker build -t pietervincken/votes-worker:$VERSION --platform=linux/amd64 -f worker/Dockerfile worker/
docker build -t pietervincken/votes-result:$VERSION --platform=linux/amd64 -f result/Dockerfile result/