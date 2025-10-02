# Dotfiles

A portable Zsh-centered dotfiles setup optimized for **VS Code** and **GitHub Codespaces**.

## Highlights
- **Zsh prompt**: Minimal fast prompt or **Powerlevel10k** theme (auto-detected).
- **Oh My Zsh**: Optional, auto-installed in Codespaces.
- **Plugins**: `git`, `z`, `fzf`, `docker`, `kubectl` (if present).
- **Modular**: `zsh/*.zsh` split for paths, aliases, functions, completions.
- **VS Code**: Default terminal profile set to `zsh`; terminal font set to Nerd Font.
- **Cross-platform**: Linux/macOS/WSL aware.
- **Idempotent**: Safe to re-run `install.sh`.

## Quick Start

### A) GitHub Codespaces (recommended)
1. Push this repo to GitHub (ideally named **dotfiles** or any public repo).
2. Enable dotfiles: **GitHub → Settings → Codespaces → Dotfiles** → Select this repo.
3. Create or rebuild a Codespace. `install.sh` runs automatically.

### B) Local (Linux/macOS)
```bash
git clone https://github.com/<you>/dotfiles ~/.dotfiles
cd ~/.dotfiles
chmod +x install.sh
./install.sh
```

If using Powerlevel10k, install a Nerd Font locally (e.g., **MesloLGS NF**) and set VS Code’s terminal font to it (`Terminal › Integrated › Font Family`).

## Toggle Features
Environment variables you can export before running `install.sh`:

- `ENABLE_P10K=1` — Install Oh My Zsh + Powerlevel10k (default in Codespaces).
- `ENABLE_FZF=1` — Ensure `fzf` is installed and wired up.
- `ENABLE_DOCKER_PLUGIN=1` — Add docker plugin to zsh.
- `ENABLE_K8S_PLUGIN=1` — Add kubectl plugin to zsh.

## Re-run Setup
```bash
./install.sh
```
Idempotent; safe to re-run. Existing files are backed up with `.bak` if needed.

## Uninstall (manual)
- Remove symlinks or restore `.bak` files.
- Remove `~/.oh-my-zsh`, `~/.p10k.zsh`, and this repo directory if desired.
