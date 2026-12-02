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

# run image
echo "run now container $container"
if docker container inspect "$container" >/dev/null 2>&1; then
    docker container rm --force "$container"
fi

docker run --detach \
    --name "$container" \
    --restart unless-stopped \
    --publish 3000:3000 \
    "$image"

