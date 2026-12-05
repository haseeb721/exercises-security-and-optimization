#!/bin/sh
# Build a Docker image from a GitHub repo and push it to Docker Hub.
# Usage: ./builder.sh <github-repo> <dockerhub-repo>
# Example: ./builder.sh mluukkai/express_app mluukkai/testing
set -e

if [ $# -ne 2 ]; then
  echo "Usage: $0 <github-repo> <dockerhub-repo>" >&2
  exit 1
fi

GITHUB_REPO="$1"
DOCKERHUB_REPO="$2"

USER="${DOCKERHUB_USERNAME:-${DOCKER_USER:-}}"
PASS="${DOCKERHUB_TOKEN:-${DOCKERHUB_PASSWORD:-${DOCKER_PASSWORD:-${DOCKER_PWD:-}}}}"

if [ -n "$USER" ] && [ -n "$PASS" ]; then
  echo "$PASS" | docker login -u "$USER" --password-stdin
fi

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

REPO_DIR="$WORKDIR/repo"
git clone "https://github.com/$GITHUB_REPO" "$REPO_DIR"
cd "$REPO_DIR"
docker build -t "$DOCKERHUB_REPO" .
docker push "$DOCKERHUB_REPO"
