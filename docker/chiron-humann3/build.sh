#!/bin/bash

IMAGE_VERSION='1.0.0'

docker rmi -f humann3-new
docker build --no-cache -t humann3-new:latest -t humann3-new:${IMAGE_VERSION} .
docker images

echo "If ready for release, run: "
echo "  docker push libbyreevesjhu/chiron-humann3"
echo "  docker push libbyreeves/chiron-humann3:${IMAGE_VERSION}"
