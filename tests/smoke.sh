#!/bin/sh
# usage: tests/smoke.sh IMAGE VARIANT NODE_MAJOR
set -eu
image=$1 variant=$2 major=$3
run() { docker run --rm "$image" sh -c "$1"; }

run "node --version | grep -q '^v${major}\.'"
run "npm --version && aws --version && git --version && zip -v >/dev/null"
run "test \"\$(pwd)\" = /www"

case $variant in
  utils|playwright) run "ssh -V" ;;
esac
case $variant in
  playwright) run "playwright --version" ;;
  chrome) run "google-chrome --version" ;;
  dind) run "docker --version && docker buildx version && docker compose version" ;;
esac
