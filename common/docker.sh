#!/bin/sh
set -eu

fpr=9DC858229FC7DD38854AE2D88D81803C0EBFCD88

install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /tmp/docker.asc
gpg --show-keys --with-colons /tmp/docker.asc | grep -q "^fpr:::::::::${fpr}:"
gpg --dearmor < /tmp/docker.asc > /etc/apt/keyrings/docker.gpg
rm /tmp/docker.asc

. /etc/os-release
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable" \
  > /etc/apt/sources.list.d/docker.list
apt-get update
apt-get install -y --no-install-recommends docker-ce-cli docker-buildx-plugin docker-compose-plugin
