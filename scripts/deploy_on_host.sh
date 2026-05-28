#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <image:tag>"
  exit 2
fi

IMAGE="$1"
CONTAINER_NAME=demo_app

echo "Pulling image $IMAGE"
docker pull "$IMAGE"

if docker ps -a --format '{{.Names}}' | grep -Eq "^${CONTAINER_NAME}$"; then
  echo "Stopping and removing existing container"
  docker rm -f ${CONTAINER_NAME} || true
fi

echo "Starting container ${CONTAINER_NAME} -> $IMAGE"
docker run -d --name ${CONTAINER_NAME} -p 80:8080 --restart unless-stopped "$IMAGE"

echo "Deployed $IMAGE"
