#!/usr/bin/env bash
set -euo pipefail

# ---------------------------
# Configuration toggles
# ---------------------------
: "${ENABLE_P10K:=}"
: "${ENABLE_FZF:=}"
: "${ENABLE_DOCKER_PLUGIN:=}"
: "${ENABLE_K8S_PLUGIN:=}"

# Enable p10k by default in Codespaces
if [[ -n "${CODESPACES:-}" || -n "${GITHUB_CODESPACES:-}" ]]; then
  ENABLE_P10K="${ENABLE_P10K:-1}"
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() { printf "[1;36m[dotfiles][0m %s
" "$*"; }
warn() { printf "[1;33m[warn][0m %s
" "$*"; }
err() { printf "[1;31m[err][0m %s
" "$*" >&2; }

is_macos() { [[ "$OSTYPE" == darwin* ]]; }
is_linux() { [[ "$OSTYPE" == linux* ]]; }
is_wsl()   { grep -qi microsoft /proc/version 2>/dev/null; }

backup_file() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    cp -a "$target" "${target}.bak.$(date +%s)"
    log "Backed up $target → ${target}.bak.*"
  fi
}

link_file() {
  local src="$1" dst="$2"
  backup_file "$dst"
  mkdir -p "$(dirname "$dst")"
  ln -snf "$src" "$dst"
  log "Linked $dst → $src"
}

cmd_exists() { command -v "$1" >/dev/null 2>&1; }

install_pkg_linux() {
  local pkg="$1"
  if ! dpkg -s "$pkg" >/dev/null 2>&1; then
    sudo apt-get update -y
    sudo apt-get install -y "$pkg"
  fi
}

install_oh_my_zsh() {
  if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    log "Installing Oh My Zsh..."
    export RUNZSH=no
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  else
    log "Oh My Zsh already installed."
  fi
}

install_p10k() {
  local theme_dir="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
  if [[ ! -d "$theme_dir" ]]; then
    log "Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$theme_dir"
  else
    log "Powerlevel10k already present."
  fi
}

ensure_fzf() {
  if cmd_exists fzf; then
    log "fzf present."
    return
  fi
  if is_linux; then
    log "Installing fzf via apt..."
    install_pkg_linux fzf || warn "Failed to install fzf via apt."
  elif is_macos && cmd_exists brew; then
    log "Installing fzf via Homebrew..."
    brew install fzf
    $(brew --prefix)/opt/fzf/install --all || true
  else
    warn "fzf not installed: unsupported platform or missing package manager."
  fi
}

setup_shell_default() {
  # Create a convenience symlink so $HOME/.dotfiles points to this repo
  ln -snf "$REPO_DIR" "$HOME/.dotfiles"

  # In Codespaces the default is usually zsh already; locally we can try to chsh
  if [[ -n "${CODESPACES:-}" || -n "${GITHUB_CODESPACES:-}" ]]; then
    log "Codespaces detected; default shell is typically zsh."
    return
  fi
  if cmd_exists zsh; then
    local zsh_path
    zsh_path="$(command -v zsh)"
    if [[ "$SHELL" != "$zsh_path" ]]; then
      log "Setting default shell to zsh for user $(whoami)"
      if is_macos; then
        sudo sh -c "grep -q '$zsh_path' /etc/shells || echo '$zsh_path' >> /etc/shells"
      fi
      chsh -s "$zsh_path" || warn "chsh failed; set default shell manually."
    fi
  else
    if is_linux; then
      log "Installing zsh..."
      install_pkg_linux zsh
    fi
  fi
}

configure_zshrc() {
  # Link the provided .zshrc and modular files
  link_file "$REPO_DIR/.zshrc" "$HOME/.zshrc"

  # If p10k enabled, ensure theme + user config
  if [[ -n "${ENABLE_P10K:-}" ]]; then
    install_oh_my_zsh
    install_p10k
    link_file "$REPO_DIR/.p10k.zsh" "$HOME/.p10k.zsh"
  fi
}

configure_git() {
  # Do not overwrite existing user name/email
  if [[ ! -f "$HOME/.gitconfig" ]]; then
    link_file "$REPO_DIR/git/.gitconfig" "$HOME/.gitconfig"
  else
    log "~/.gitconfig exists; not linking default."
  fi
}

configure_vscode_settings() {
  # VS Code user settings (honors Codespaces & local VS Code)
  local vs_settings_dir="$HOME/.config/Code/User"
  if [[ "$OSTYPE" == darwin* ]]; then
    vs_settings_dir="$HOME/Library/Application Support/Code/User"
  fi
  mkdir -p "$vs_settings_dir"
  if [[ ! -f "$vs_settings_dir/settings.json" ]]; then
    link_file "$REPO_DIR/.vscode/settings.json" "$vs_settings_dir/settings.json"
  else
    log "VS Code settings.json exists; not overwriting. Review .vscode/settings.json for key ideas."
  fi
}

configure_editorconfig() {
  link_file "$REPO_DIR/.editorconfig" "$HOME/.editorconfig"
}

install_fonts_optional() {
  # Only informative; fonts must be on the client machine for VS Code terminal
  if [[ -n "${CODESPACES:-}" || -n "${GITHUB_CODESPACES:-}" ]]; then
    log "For icons, install a Nerd Font locally on your computer (e.g., MesloLGS NF) and set VS Code terminal font."
  elif is_macos || is_linux; then
    chmod +x "$REPO_DIR/scripts/install-fonts.sh"
    # Uncomment to install MesloLGS NF locally:
    # "$REPO_DIR/scripts/install-fonts.sh" || warn "Font install script failed."
  fi
}

configure_optional_tools() {
  [[ -n "${ENABLE_FZF:-}" ]] && ensure_fzf
}

main() {
  log "Starting dotfiles setup from $REPO_DIR"

  setup_shell_default
  configure_zshrc
  configure_git
  configure_vscode_settings
  configure_editorconfig
  configure_optional_tools
  install_fonts_optional

  log "Done. Reload your shell: 'exec zsh' or restart terminal."
  if [[ -n "${ENABLE_P10K:-}" ]]; then
    log "If first run, Powerlevel10k wizard may start. Re-run with: p10k configure"
  fi
}

main "$@"
