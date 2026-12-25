#!/bin/bash
#
# Builds the container image with the build tools (see Dockerfile) for the CI workflows and optionally pushes it to a
# container registry.
#
# Usage: ./container-image.sh [--push] [REGISTRY_PATH]
#
# REGISTRY_PATH defaults to code.winterstein.biz/adrian. The image is named <REGISTRY_PATH>/forgejo_zola:latest.
# Pushing requires a login to the registry (docker login <host>) with a token that has the "write:package" scope.

# get the directory in which this script is located (the theme source dir)
SOURCE_DIR=$(cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd)

PUSH=false
if [[ $1 == "--push" ]]; then
    PUSH=true
    shift
fi

if [[ $# -gt 1 || $1 == -* ]]; then
    echo "Usage: $0 [--push] [REGISTRY_PATH]" >&2
    exit 1
fi

REGISTRY_PATH="${1:-code.winterstein.biz/adrian}"
IMAGE="$REGISTRY_PATH/forgejo_zola:latest"

echo "Building $IMAGE"
docker build --pull -t "$IMAGE" --target zola_ci "$SOURCE_DIR" || exit 2

if [[ $PUSH == true ]]; then
    REGISTRY_HOST="${REGISTRY_PATH%%/*}"
    echo "Logging in to $REGISTRY_HOST (skipped, if already logged in)"
    docker login --get-login "$REGISTRY_HOST" > /dev/null 2>&1 || docker login "$REGISTRY_HOST" || exit 3

    echo "Pushing $IMAGE"
    docker push "$IMAGE" || exit 4
fi
