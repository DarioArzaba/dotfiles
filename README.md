# Dotfiles

My Linux Mint setup: configs, install scripts and a setup checker, so a fresh machine is ready to use in one command.

[Explore the docs »](https://www.chezmoi.io/)

## About

This repo uses [chezmoi](https://www.chezmoi.io/) to place my dotfiles and run install scripts, [mise](https://mise.jdx.dev/) to manage language runtimes and CLI tools, and a `check-setup` script that lists everything that is (or isn't) set up, each failure with a suggested fix.

Built for and tested on:

* Linux Mint 22.3 Zena, Cinnamon, X11 (Ubuntu 24.04 noble base)

What's managed:

| Area | Files / scripts |
|---|---|
| Shell | `.zshrc`, `.bashrc`, Oh My Zsh, zsh as default shell |
| Terminal | WezTerm config, Hack Nerd Font |
| Editor | Neovim config (plugins pinned in `lazy-lock.json`, Mason LSPs, treesitter parsers, `site-dar` colorscheme) |
| Runtimes | `~/.config/mise/config.toml` (node, python, java, go, dart, kotlin, lazygit, tree-sitter...), rustup |
| Apps | apt packages, `.deb` apps (Chrome, VSCode Insiders, Steam), flatpaks |
| Desktop | Cinnamon settings (`dconf/cinnamon.dconf`), Caps Lock delay fix, IDE launchers |
| Git | `.gitconfig` |
| Checker | `~/.local/bin/check-setup` |

## Installation

1. Download [Linux Mint](https://linuxmint.com/download.php), flash it to a USB drive with [Rufus](https://rufus.ie/en/) and install it (erase disk).
2. On first boot:
   * Welcome screen: pick desktop colors.
   * Driver Manager: select `nvidia-driver-XXX-open` (instead of Nouveau), apply and **reboot**.
   * Update Manager: install all updates.
   * Timeshift: set up weekly snapshots.

## Manual steps

These can't be scripted (licenses, logins, GUI-only settings or no stable download URL):

2. **Chrome:** sign in and install Bitwarden.
3. **IntelliJ IDEA:** download the tar from [jetbrains.com/idea](https://www.jetbrains.com/idea/). The launcher is already in place and points to `/opt/idea`:

```bash
sudo tar -xzf ~/Downloads/idea-*.tar.gz -C /opt
sudo mv /opt/idea-IU-* /opt/idea
sudo chown -R $USER:$USER /opt/idea   # lets IDEA update itself
/opt/idea/bin/idea                     # first run: initial configs
```

4. **Android Studio:** download the tar from [developer.android.com/studio](https://developer.android.com/studio). The launcher points to `/opt/android-studio`:

```bash
sudo tar -xzf ~/Downloads/android-studio-*.tar.gz -C /opt
sudo chown -R $USER:$USER /opt/android-studio
/opt/android-studio/bin/studio
```

5. **Steam:** on first launch it installs a few extra packages.
6. **Vortex (mods):** download the latest `.deb` from [Arkazzae/VortexLinux](https://github.com/Arkazzae/VortexLinux/releases) and run `sudo apt install ./vortex-linux_*_amd64.deb` (or double click it).
7. **LosslessCut:** download the AppImage from [mifi/lossless-cut](https://github.com/mifi/lossless-cut/releases), then right click → Properties → Permissions → Allow executing.
8. **Other launchers:** [Epic launcher](https://launcher.epicgames.com/) (Linux alpha); Rockstar, EA and Ubisoft through Lutris; GOG and Amazon through Heroic.
9. **OBS:** Settings → Output → Recording → Advanced: Hybrid MP4, NVIDIA NVENC AV1, libfdk AAC, CQP 20, keyframe interval 2, P5, HQ, two passes, B-frames 2.
10. **Obsidian:** apply my theme [Arzaba](https://github.com/DarioArzaba/Obsidian-Theme-Arzaba) and install plugins.

## Chezmoi

Make sure git is installed (chezmoi uses it to clone this repo):

```bash
sudo apt install -y git
```

Install chezmoi, clone this repo and apply everything. It asks for your sudo password and, at `chsh`, your login password. Mason and the treesitter might take a bit:

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply DarioArzaba
```

**Log out and back in** (zsh as login shell, libvirt group and the Caps Lock layout only take effect on a new session), open WezTerm and run:

```bash
check-setup
```

Everything should be green. Each red line prints a `↳ fix:` hint.

To push changes from this machine later, sign in to GitHub once (choose **HTTPS**, **Yes** to authenticate Git, **Login with a web browser**):

```bash
gh auth login
```

## Additional Usage

Chezmoi keeps a copy of every file in `~/.local/share/chezmoi` (`chezmoi cd` opens a shell there). Your real files stay where they are; `chezmoi apply` writes the repo's version over them and runs the scripts.

```bash
# Edit a tracked file, then copy the change back into the repo
chezmoi re-add ~/.zshrc

# Track a new file
chezmoi add ~/.config/some-app/config.toml

# Add a runtime or CLI tool (the mise script reruns on the next apply)
mise use -g bun && chezmoi re-add ~/.config/mise/config.toml

# Add an apt package or flatpak: edit the list in the script, then apply
chezmoi edit "$(chezmoi source-path)/run_onchange_before_20-apt-packages.sh"   # or ..._70-flatpaks.sh
chezmoi apply

# After :Lazy update in Neovim
chezmoi re-add ~/.config/nvim/lazy-lock.json

# After changing Cinnamon settings (themes, panels, keybinds)
dconf dump /org/cinnamon/ > "$(chezmoi source-path)/dconf/cinnamon.dconf"

# Check and publish
check-setup                  # is this machine fully set up?
chezmoi diff                 # what apply would change
chezmoi cd
git add -A && git commit -m "update dotfiles" && git push
exit

# Pull changes made on another machine
chezmoi update

# Scripts
chezmoi apply --dry-run -v                          # preview which scripts would run
chezmoi state delete-bucket --bucket=scriptState    # forget run_once history: they all run again next apply
chezmoi state delete-bucket --bucket=entryState     # same for run_onchange
```

### Scripts

Chezmoi runs scripts on apply. `run_once_` scripts run only once as long as the script file does not change, `run_onchange_` run only when its contents (or the file whose hash it includes) change, `run_` will always run on every apply and (`before_`, `after_` run before-after files are written.

| Script | What it does |
|---|---|
| `run_once_before_10-apt-repos.sh` | WezTerm and Spotify repos (keys in `/usr/share/keyrings`), i386 for Steam |
| `run_onchange_before_20-apt-packages.sh` | apt packages |
| `run_once_before_30-debs.sh` | Chrome, VSCode Insiders, Steam from their `.deb` |
| `run_once_after_40-shell-tools.sh` | Oh My Zsh, zsh as default shell, mise, rustup + rust-analyzer, Neovim (release tarball), Hack Nerd Font, Claude Code |
| `run_onchange_after_50-system-files.sh.tmpl` | Caps Lock fix into `/usr/share/X11/xkb/symbols/custom`, libvirt group and socket |
| `run_onchange_after_60-mise-tools.sh.tmpl` | `mise install` when `config.toml` changes |
| `run_onchange_after_70-flatpaks.sh` | Obsidian, OBS, Lutris, Bottles, Heroic |
| `run_onchange_after_80-neovim-plugins.sh.tmpl` | `Lazy restore`, Mason language servers, treesitter parsers when `lazy-lock.json` changes |
| `run_onchange_after_85-cinnamon.sh.tmpl` | `dconf load` of the Cinnamon settings |
| `run_after_99-check-setup.sh` | runs `check-setup` after every apply |

Repo-only files (not copied into `~`, see `.chezmoiignore`): `README.md`, `LICENSE`, `system/` (files installed outside `~`) and `dconf/`.

## License

Distributed under the [MIT License](https://mit-license.org/).

## Contact

Dario Arzaba - dario.arzaba@gmail.com
