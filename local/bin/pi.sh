#!/usr/bin/env bash

if [[ "$1" == "--config" ]]; then
  docker run --rm -it \
    -v pi-agent-home:/data \
    pi-config
else

  docker run --rm -it \
    -e HOST_UID="$(id -u)" \
    -e HOST_GID="$(id -g)" \
    -v "$PWD:/workspace" \
    -v pi-agent-home:/home/agent/.pi/agent \
    -w /workspace \
    pi-sandbox
fi
