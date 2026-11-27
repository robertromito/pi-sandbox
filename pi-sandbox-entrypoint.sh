#!/usr/bin/env bash
set -e

: "${HOST_UID:?Set HOST_UID}"
: "${HOST_GID:?Set HOST_GID}"

groupmod --non-unique --gid "$HOST_GID" pi-agent
usermod --non-unique --uid "$HOST_UID" pi-agent

mkdir -p "$HOME/.pi/agent"
chown -R pi-agent:pi-agent "$HOME"

exec gosu pi-agent "$@"
