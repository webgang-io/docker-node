FROM ubuntu:24.04

ARG NODE_MAJOR
ENV TZ=UTC

COPY common /tmp/common
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl git gnupg unzip zip \
 && /tmp/common/node.sh \
 && /tmp/common/awscli.sh \
 && /tmp/common/chrome.sh \
 && npm config set cache /tmp/npm_cache --global \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* /tmp/common

# Puppeteer would download its own Chromium otherwise.
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true

WORKDIR /www
