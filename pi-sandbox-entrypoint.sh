#!/usr/bin/env bash
set -e

: "${HOST_UID:?Set HOST_UID}"
: "${HOST_GID:?Set HOST_GID}"

# Only adjust Pi's state directory, not the bind-mounted project.
mkdir -p "$HOME/.pi/agent"
chown -R "$HOST_UID:$HOST_GID" "$HOME/.pi/agent"

exec gosu "$HOST_UID:$HOST_GID" "$@"
