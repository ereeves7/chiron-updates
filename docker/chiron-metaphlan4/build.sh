#!/bin/bash

IMAGE_VERSION='1.0.0'

docker rmi -f metaphlan4
docker build --no-cache -t metaphlan4:latest -t metaphlan4${IMAGE_VERSION} .
docker images

echo "If ready for release, run: "
echo "  docker push libbyreevesjhu/chiron-metaphlan"
echo "  docker push libbyreeves/chiron-metaphlan:${IMAGE_VERSION}"
