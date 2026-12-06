#!/usr/bin/env bash
# Flatpak apps. Edit the list and `chezmoi apply` installs the new ones.
set -euo pipefail
echo "==> [70] flatpaks"

APPS=(
  md.obsidian.Obsidian
  com.obsproject.Studio
  net.lutris.Lutris
  com.usebottles.bottles
  com.heroicgameslauncher.hgl
)

flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install -y --noninteractive flathub "${APPS[@]}"
