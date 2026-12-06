#!/usr/bin/env bash
# Oh My Zsh, default shell, mise, rustup, Neovim, Hack Nerd Font, Claude Code.
# Runs AFTER dotfiles are written, so .zshrc / .bashrc already exist.
set -euo pipefail
echo "==> [40] shell tools"
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

# Oh My Zsh (keep the .zshrc chezmoi just wrote)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# zsh as login shell
if [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
  chsh -s "$(command -v zsh)"
fi

# mise
command -v mise >/dev/null || curl -fsSL https://mise.run | sh

# Rust (rustup puts `. ~/.cargo/env` in .profile/.zshenv; .bashrc already has it)
command -v rustup >/dev/null || \
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
rustup component add rust-analyzer

# Neovim (latest release tarball; apt version lags behind)
if [ ! -x /opt/nvim-linux-x86_64/bin/nvim ]; then
  TMP=$(mktemp -d)
  curl -fsSL -o "$TMP/nvim.tar.gz" https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
  sudo tar -C /opt -xzf "$TMP/nvim.tar.gz"
  sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
  rm -rf "$TMP"
fi

# Hack Nerd Font (WezTerm font)
if ! fc-list | grep -qi "Hack Nerd Font"; then
  TMP=$(mktemp -d)
  curl -fsSL -o "$TMP/Hack.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip
  mkdir -p "$HOME/.local/share/fonts/HackNerdFont"
  unzip -oq "$TMP/Hack.zip" -d "$HOME/.local/share/fonts/HackNerdFont"
  fc-cache -f >/dev/null
  rm -rf "$TMP"
fi

# Claude Code
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
