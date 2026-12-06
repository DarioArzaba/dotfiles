#!/usr/bin/env bash
# apt packages. Edit the list and `chezmoi apply` installs the new ones.
set -euo pipefail
echo "==> [20] apt packages"

PACKAGES=(
  # build tools / CLI
  build-essential git gh curl unzip xclip ripgrep fd-find tree brightnessctl
  # languages not managed by mise
  python3 python3.12-venv ruby-full php-cli lua5.4 luarocks composer racket
  # shell + terminal
  zsh wezterm
  # virtualization
  virt-manager qemu-system-x86 libvirt-daemon-system
  # apps
  spotify-client vlc calibre gthumb flatpak
  # needed by dconf load / fonts
  dconf-cli fontconfig
)

sudo apt-get install -y "${PACKAGES[@]}"
