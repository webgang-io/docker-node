#!/bin/sh
set -eu

version=${AWSCLI_VERSION:-2.44.5}
case "$(uname -m)" in
  x86_64) arch=x86_64 ;;
  aarch64) arch=aarch64 ;;
  *) echo "unsupported architecture $(uname -m)" >&2; exit 1 ;;
esac
url=https://awscli.amazonaws.com/awscli-exe-linux-${arch}-${version}.zip
dir=$(dirname "$0")

work=$(mktemp -d)
curl -fsSL "$url" -o "$work/awscli.zip"
curl -fsSL "$url.sig" -o "$work/awscli.zip.sig"

# AWS publishes a detached signature, not a checksum. The key is kept in the
# repo and its fingerprint is listed in the AWS CLI install guide.
GNUPGHOME=$work/gnupg
export GNUPGHOME
mkdir -m 0700 "$GNUPGHOME"
gpg --import "$dir/awscli.asc"
gpg --verify "$work/awscli.zip.sig" "$work/awscli.zip"
gpg --list-keys --with-colons | grep -q '^fpr:::::::::FB5DB77FD5C118B80511ADA8A6310ACC4672475C:'

unzip -q "$work/awscli.zip" -d "$work"
"$work/aws/install"
rm -rf "$work"
