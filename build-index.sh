#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"
SUITE=forky
DIST="dists/$SUITE"
RELEASE="$(mktemp)"
trap 'rm -f "${RELEASE:?}"' EXIT

rm -rf dists
mkdir -p "$DIST/main/binary-amd64"
apt-ftparchive --arch amd64 packages pool >"$DIST/main/binary-amd64/Packages"
gzip -9nk "$DIST/main/binary-amd64/Packages"
apt-ftparchive \
    -o APT::FTPArchive::Release::Origin=vltOS \
    -o APT::FTPArchive::Release::Label=vltOS \
    -o APT::FTPArchive::Release::Suite="$SUITE" \
    -o APT::FTPArchive::Release::Codename="$SUITE" \
    -o APT::FTPArchive::Release::Components=main \
    -o APT::FTPArchive::Release::Architectures=amd64 \
    release "$DIST" >"$RELEASE"
install -m 644 "$RELEASE" "$DIST/Release"

if [ -n "${VLTOS_REPO_KEY:-}" ]; then
    gpg --batch --yes --local-user "$VLTOS_REPO_KEY" --clearsign -o "$DIST/InRelease" "$DIST/Release"
    gpg --batch --yes --local-user "$VLTOS_REPO_KEY" -abs -o "$DIST/Release.gpg" "$DIST/Release"
else
    echo "warning: VLTOS_REPO_KEY not set, the index is unsigned" >&2
fi
