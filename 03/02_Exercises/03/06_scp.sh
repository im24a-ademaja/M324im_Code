#!/bin/bash
set -euo pipefail
#

TARGET_HOST="${EC2_HOST:-}"
TARGET_USER="${EC2_USER:-}"
TARGET_DIR="${REMOTE_DIR:-trafficlight}"
KEY_FILE="${SSH_KEY_FILE:-}"

if [[ ! "$TARGET_HOST" =~ ^[A-Za-z0-9.-]+$ ]]; then
    echo "Error: set EC2_HOST to an EC2 IPv4 address or DNS name." >&2
    exit 1
fi

if [[ ! "$TARGET_USER" =~ ^[A-Za-z_][A-Za-z0-9_-]*$ ]]; then
    echo "Error: set EC2_USER to the SSH username." >&2
    exit 1
fi

if [[ ! "$TARGET_DIR" =~ ^[A-Za-z0-9_-]+$ ]]; then
    echo "Error: REMOTE_DIR may contain only letters, numbers, underscores, and hyphens." >&2
    exit 1
fi

if [[ -z "$KEY_FILE" || ! -r "$KEY_FILE" ]]; then
    echo "Error: SSH_KEY_FILE must point to a readable private key." >&2
    exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REMOTE="${TARGET_USER}@${TARGET_HOST}"
SSH_OPTIONS=(-i "$KEY_FILE" -o BatchMode=yes -o StrictHostKeyChecking=yes)

ssh "${SSH_OPTIONS[@]}" "$REMOTE" "mkdir -p '$TARGET_DIR'"
scp "${SSH_OPTIONS[@]}" -r \
    "$SCRIPT_DIR/backend" \
    "$SCRIPT_DIR/Dockerfile" \
    "$SCRIPT_DIR/01_params.sh" \
    "$SCRIPT_DIR/02_setup.sh" \
    "$SCRIPT_DIR/03_run.sh" \
    "$SCRIPT_DIR/04_install-node.sh" \
    "$SCRIPT_DIR/05_test-api.sh" \
    "$SCRIPT_DIR/package.json" \
    "$SCRIPT_DIR/trafficlight.test.js" \
    "$REMOTE:$TARGET_DIR/"