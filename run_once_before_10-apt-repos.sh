#!/usr/bin/env bash
# Third-party apt repos (WezTerm, Spotify) + i386 for Steam. Runs once per machine.
set -euo pipefail
echo "==> [10] apt repositories"

sudo apt-get update
sudo apt-get install -y curl gnupg ca-certificates
sudo dpkg --add-architecture i386

# WezTerm
curl -fsSL https://apt.fury.io/wez/gpg.key | sudo gpg --yes --dearmor -o /usr/share/keyrings/wezterm-fury.gpg
sudo chmod 644 /usr/share/keyrings/wezterm-fury.gpg
printf '%s\n' 'Types: deb' 'URIs: https://apt.fury.io/wez/' 'Suites: *' 'Components: *' \
  'Signed-By: /usr/share/keyrings/wezterm-fury.gpg' | sudo tee /etc/apt/sources.list.d/wezterm.sources >/dev/null

# Spotify (key scoped to its own repo, not trusted.gpg.d)
curl -fsSL https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.asc \
  | sudo gpg --yes --dearmor -o /usr/share/keyrings/spotify.gpg
sudo chmod 644 /usr/share/keyrings/spotify.gpg
echo "deb [signed-by=/usr/share/keyrings/spotify.gpg] https://repository.spotify.com stable non-free" \
  | sudo tee /etc/apt/sources.list.d/spotify.list >/dev/null

sudo apt-get update
