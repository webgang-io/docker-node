FROM ubuntu:24.04

ARG NODE_MAJOR
ARG PLAYWRIGHT_VERSION=1.66.1
ENV TZ=UTC

COPY common /tmp/common
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl git gnupg openssh-client unzip zip \
 && /tmp/common/node.sh \
 && /tmp/common/awscli.sh \
 && npm config set cache /tmp/npm_cache --global \
 && npm install -g playwright@${PLAYWRIGHT_VERSION} \
 && playwright install --with-deps \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* /tmp/common /tmp/npm_cache

WORKDIR /www
