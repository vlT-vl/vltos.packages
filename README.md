# vltos.packages

APT repository of the vltOS packages (suite `forky`, component `main`, amd64).

vltOS systems have it configured by `vltos-release`. To add it by hand:

```sh
sudo curl -fsSL https://raw.githubusercontent.com/vlT-vl/vltos.packages/main/vltos-archive-keyring.asc \
    -o /usr/share/keyrings/vltos-archive-keyring.asc
printf 'Types: deb\nURIs: https://raw.githubusercontent.com/vlT-vl/vltos.packages/main\nSuites: forky\nComponents: main\nArchitectures: amd64\nSigned-By: /usr/share/keyrings/vltos-archive-keyring.asc\n' |
    sudo tee /etc/apt/sources.list.d/vltos.sources
sudo apt update
```
