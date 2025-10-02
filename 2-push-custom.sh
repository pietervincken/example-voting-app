#!/bin/sh

set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <version>"
  exit 1
fi

VERSION=$1

docker push pietervincken/votes-vote:$VERSION
docker push pietervincken/votes-worker:$VERSION
docker push pietervincken/votes-result:$VERSION