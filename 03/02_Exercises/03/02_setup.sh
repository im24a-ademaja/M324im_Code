#!/usr/bin/bash
set -euo pipefail

# Attention:
# Change CRLF (Windows) to LF (Unix on AWS) in your Editor
#
# Set variable PARAMS
PARAMS="${PARAMS:-./01_params.sh}"
# check if PARAMS is set else exit
if [[ ! -f "$PARAMS" ]]; then
    echo "Error: parameters file not found: $PARAMS" >&2
    exit 1
fi
# import PARAMS
source "$PARAMS"

if [[ ! -f "$file" ]]; then
    echo "Error: Dockerfile not found: $file" >&2
    exit 1
fi

# Build a dockerfile
echo "build image"
docker build --tag "$image" --file "$file" .
# List images
docker image ls "$image"

