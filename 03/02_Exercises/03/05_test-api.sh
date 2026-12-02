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

# Set variable MOD to node_modules
MOD="node_modules"
# Check if node_modules exists
if [[ ! -d "$MOD" ]]; then
    # If not then set variable file to package.json
    file="package.json"
    # Check if package.json exists
    if [[ ! -f "$file" ]]; then
      # exist if not
        echo "Error: $file not found; cannot install test dependencies." >&2
        exit 1
    else
      # else install dependencies
        npm install --no-audit --no-fund
    fi
fi

echo "test api of container $container"
API_URL="${API_URL:-http://127.0.0.1:3000}"
export API_URL

curl --fail --silent --show-error "$API_URL/api/welcome" >/dev/null
npm test -- --runInBand
