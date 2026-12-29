<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/vltos-logo-dark.svg">
    <img src="assets/vltos-logo-light.svg" alt="vltOS" width="240">
  </picture>
</p>

<h1 align="center">vltos.packages</h1>

<p align="center">The APT repository of the vltOS packages.</p>

<p align="center">
  <b>Last update</b> 2026-12-29 18:29 UTC &nbsp;·&nbsp; <b>Packages</b> 14 &nbsp;·&nbsp; <b>Suite</b> forky &nbsp;·&nbsp; <b>Arch</b> amd64
</p>

---

## Packages

| Package | Version | Size | Description |
|---|---|---:|---|
| [`vltos-about`](pool/vltos-about/vltos-about_0.1.0~vltos20261226_all.deb) | 0.1.0~vltos20261226 | 14 KB | vltOS About page |
| [`vltos-boot`](pool/vltos-boot/vltos-boot_0.1.0~vltos20261226_all.deb) | 0.1.0~vltos20261226 | 19.6 MB | vltOS boot screen |
| [`vltos-control-center`](pool/vltos-control-center/vltos-control-center_51.1-2+vltos20261226_amd64.deb) | 51.1-2+vltos20261226 | 1.6 MB | GNOME Settings with the vltOS About page |
| [`vltos-desktop-base`](pool/vltos-desktop-base/vltos-desktop-base_0.1.0~vltos20261224_all.deb) | 0.1.0~vltos20261224 | 1 KB | vltOS replacement for desktop-base |
| [`vltos-desktop`](pool/vltos-desktop/vltos-desktop_0.1.0~vltos20261225_all.deb) | 0.1.0~vltos20261225 | 1 KB | vltOS desktop |
| [`vltos-monitor`](pool/vltos-monitor/vltos-monitor_0.1.0~vltos20261226_all.deb) | 0.1.0~vltos20261226 | 9 KB | vltOS System Monitor |
| [`vltos-quickshell`](pool/vltos-quickshell/vltos-quickshell_0.3.2-1~vltos20261223_amd64.deb) | 0.3.2-1~vltos20261223 | 1.7 MB | Quickshell for vltOS |
| [`vltos-release`](pool/vltos-release/vltos-release_0.1.0~vltos20261229_all.deb) | 0.1.0~vltos20261229 | 5 KB | vltOS identity |
| [`vltos-shell`](pool/vltos-shell/vltos-shell_0.1.0~vltos20261229.1733_all.deb) | 0.1.0~vltos20261229.1733 | 2.8 MB | vltOS changes to GNOME Shell |
| [`vltos-terminal`](pool/vltos-terminal/vltos-terminal_0.1.0~vltos20261225_all.deb) | 0.1.0~vltos20261225 | 2 KB | vltOS terminal |
| [`vltos-theming`](pool/vltos-theming/vltos-theming_0.1.0~vltos20261224_all.deb) | 0.1.0~vltos20261224 | 4 KB | vltOS theming |
| [`vltos-updates`](pool/vltos-updates/vltos-updates_0.1.0~vltos20261229.1736_all.deb) | 0.1.0~vltos20261229.1736 | 9 KB | vltOS Updates |
| [`vltos-wallpapers`](pool/vltos-wallpapers/vltos-wallpapers_0.1.0~vltos20261224_all.deb) | 0.1.0~vltos20261224 | 22.1 MB | vltOS wallpapers |
| [`vltos-yaru`](pool/vltos-yaru/vltos-yaru_25.10.3-3+vltos20261223_all.deb) | 25.10.3-3+vltos20261223 | 1.1 MB | Yaru neutral for vltOS |

## Updating

vltOS systems already have this repository, configured by `vltos-release`. Updates show up in **vltOS Updates**, or:

```sh
sudo apt update
sudo apt upgrade
```

## Adding it by hand

```sh
sudo curl -fsSL https://raw.githubusercontent.com/vlT-vl/vltos.packages/main/vltos-archive-keyring.asc \\
    -o /usr/share/keyrings/vltos-archive-keyring.asc

sudo tee /etc/apt/sources.list.d/vltos.sources <<'EOF'
Types: deb
URIs: https://raw.githubusercontent.com/vlT-vl/vltos.packages/main
Suites: forky
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/vltos-archive-keyring.asc
EOF

sudo apt update
```

## Signing key

The index is signed. Key fingerprint:

```
EAA4 8308 F7F6 06BB DA5A 1B1E B5C6 0583 388B B8B4
```
