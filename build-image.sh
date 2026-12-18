#!/bin/sh
set -eu
[ "$#" -gt 0 ] || { echo "Usage: build-image.sh <tag> [<tag>...]" >&2; exit 1; }
: "${NODE_AUTH_TOKEN:?GitHub token with read:packages required, see README.md}"

for TAG in "$@"; do set -- "$@" -t "$TAG"; shift; done
docker build --secret id=node_auth_token,env=NODE_AUTH_TOKEN "$@" .
IMAGE="$2"

CONTAINER=$(docker run -d -p 127.0.0.1::8080 "$IMAGE" start-dev)
trap 'docker rm -f "$CONTAINER" > /dev/null' EXIT
trap 'exit 130' INT TERM
URL="http://$(docker port "$CONTAINER" 8080/tcp | head -n 1)/realms/master"
timeout 180 sh -c "until curl -sf -o /dev/null '$URL'; do sleep 3; done" || {
	docker logs "$CONTAINER"
	echo "✖ Keycloak did not start from $IMAGE" >&2
	exit 1
}
echo "✔ Keycloak started from $IMAGE"
