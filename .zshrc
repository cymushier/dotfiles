
# =============================
# Zsh bootstrap (modular)
# =============================

export ZDOTDIR="$HOME"
export EDITOR="code -w"
export VISUAL="$EDITOR"

# Locale (avoid locale warnings)
export LANG="${LANG:-en_US.UTF-8}"
export LC_ALL="${LC_ALL:-en_US.UTF-8}"

# Detect Codespaces
export IN_CODESPACES=""
if [[ -n "${CODESPACES:-}" || -n "${GITHUB_CODESPACES:-}" ]]; then
  IN_CODESPACES="1"
fi

# Oh My Zsh + Powerlevel10k (if installed)
if [[ -d "$HOME/.oh-my-zsh" ]]; then
  export ZSH="$HOME/.oh-my-zsh"
  ZSH_THEME="powerlevel10k/powerlevel10k"
  # Plugins (add/remove as needed)
  plugins=(git z)
  command -v fzf >/dev/null 2>&1 && plugins+=("fzf")
  command -v kubectl >/dev/null 2>&1 && plugins+=("kubectl")
  command -v docker >/dev/null 2>&1 && plugins+=("docker")
  source "$ZSH/oh-my-zsh.sh"
fi

# Minimal prompt fallback if p10k not available
if [[ ! -s "$HOME/.p10k.zsh" ]]; then
  # Load a fast minimal prompt
  [[ -f "$HOME/.dotfiles/zsh/prompt-minimal.zsh" ]] && source "$HOME/.dotfiles/zsh/prompt-minimal.zsh"
  [[ -f "$HOME/zsh/prompt-minimal.zsh" ]] && source "$HOME/zsh/prompt-minimal.zsh"
fi

# Load p10k if present
[[ -r "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

# Modular zsh pieces (paths, aliases, functions, completions, codespaces tweaks)
for f in "$HOME/.dotfiles/zsh/path.zsh"          "$HOME/.dotfiles/zsh/aliases.zsh"          "$HOME/.dotfiles/zsh/functions.zsh"          "$HOME/.dotfiles/zsh/completions.zsh"          "$HOME/.dotfiles/zsh/codespaces.zsh"; do
  [[ -f "$f" ]] && source "$f"
done

# History settings
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_DUPS SHARE_HISTORY HIST_FCNTL_LOCK

# Keybindings
bindkey -e                       # Emacs mode
bindkey '^P' up-history
bindkey '^N' down-history

# Safer default umask
umask 022

# Useful environment defaults
export PATH="$HOME/bin:$HOME/.local/bin:$PATH"

# Node & Python envs if present
[[ -s "$HOME/.nvm/nvm.sh" ]] && source "$HOME/.nvm/nvm.sh"
[[ -s "$HOME/.asdf/asdf.sh" ]] && source "$HOME/.asdf/asdf.sh"
[[ -s "$HOME/.pyenv/bin/pyenv" ]] && eval "$("$HOME/.pyenv/bin/pyenv" init -)"

# Codespaces prompt hint if minimal prompt is used
if [[ -n "$IN_CODESPACES" && ! -s "$HOME/.p10k.zsh" ]]; then
  PROMPT="%F{cyan}codespace%f:%F{yellow}%~%f %# "
fi
