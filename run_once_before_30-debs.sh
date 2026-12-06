#!/usr/bin/env bash
# Apps that ship as a .deb download (each adds its own apt repo for updates).
set -euo pipefail
echo "==> [30] .deb apps"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

install_deb() {  # name url
  if dpkg -s "$1" >/dev/null 2>&1; then echo "   $1 already installed"; return; fi
  echo "   downloading $1"
  curl -fsSL -o "$TMP/$1.deb" "$2"
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "$TMP/$1.deb"
}

install_deb google-chrome-stable "https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb"
install_deb code-insiders        "https://code.visualstudio.com/sha/download?build=insider&os=linux-deb-x64"
install_deb steam-launcher       "https://cdn.fastly.steamstatic.com/client/installer/steam.deb"
