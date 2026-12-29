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
[ "$(grep -c '^Package: ' "$DIST/main/binary-amd64/Packages")" -eq "$(find pool -name '*.deb' | wc -l)" ] || {
    echo "error: some packages of pool/ are not in the index" >&2
    exit 1
}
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

fingerprint="$(gpg --show-keys --with-colons vltos-archive-keyring.asc | awk -F: '$1 == "fpr" { print $10; exit }' | sed 's/..../& /g; s/ $//')"
packages="$(grep -c '^Package: ' "$DIST/main/binary-amd64/Packages")"
updated="$(date -u '+%Y-%m-%d %H:%M UTC')"
URL=https://raw.githubusercontent.com/vlT-vl/vltos.packages/main

cat >README.md <<README
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/vltos-logo-dark.svg">
    <img src="assets/vltos-logo-light.svg" alt="vltOS" width="240">
  </picture>
</p>

<h1 align="center">vltos.packages</h1>

<p align="center">The APT repository of the vltOS packages.</p>

<p align="center">
  <b>Last update</b> $updated &nbsp;·&nbsp; <b>Packages</b> $packages &nbsp;·&nbsp; <b>Suite</b> $SUITE &nbsp;·&nbsp; <b>Arch</b> amd64
</p>

---

## Packages

| Package | Version | Size | Description |
|---|---|---:|---|
$(awk '
    function flush() { if (name != "") printf "| [`%s`](%s) | %s | %s | %s |\n", name, file, version, size < 1000000 ? sprintf("%.0f KB", size / 1000) : sprintf("%.1f MB", size / 1000000), text; name = "" }
    /^Package: / { name = $2 }
    /^Version: / { version = $2 }
    /^Filename: / { file = $2 }
    /^Size: / { size = $2 }
    /^Description: / { text = substr($0, 14) }
    /^$/ { flush() }
    END { flush() }
' "$DIST/main/binary-amd64/Packages" | sort)

## Updating

vltOS systems already have this repository, configured by \`vltos-release\`. Updates show up in **vltOS Updates**, or:

\`\`\`sh
sudo apt update
sudo apt upgrade
\`\`\`

## Adding it by hand

\`\`\`sh
sudo curl -fsSL $URL/vltos-archive-keyring.asc \\\\
    -o /usr/share/keyrings/vltos-archive-keyring.asc

sudo tee /etc/apt/sources.list.d/vltos.sources <<'EOF'
Types: deb
URIs: $URL
Suites: $SUITE
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/vltos-archive-keyring.asc
EOF

sudo apt update
\`\`\`

## Signing key

The index is signed. Key fingerprint:

\`\`\`
$fingerprint
\`\`\`
README
