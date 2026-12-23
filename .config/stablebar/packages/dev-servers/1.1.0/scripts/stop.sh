#!/bin/bash
set -euo pipefail

pid=$1
port=$2
container=${3-}
host=${4-}

# The helper process forwards every container's ports, so stop only the container. Its ID, unlike
# its name, can't reach a newer container that took the name after the list was read, and the
# daemon the list was read from still answers if the Docker context changed since.
if [[ -n $container ]]; then
  docker --host "$host" stop "$container" > /dev/null
  exit
fi

process=$(lsof -nP -a -u "$(id -un)" -p "$pid" -iTCP:"$port" -sTCP:LISTEN -Fc | sed -n 's/^c//p') || exit 0

# A helper's row has no container name when docker couldn't be asked; stopping it would cut every container.
case $process in
  OrbStack* | com.docker*)
    printf '%s forwards the ports of every container, so Stop leaves it running.\n' "$process" >&2
    exit 1
    ;;
esac

kill -TERM "$pid"
