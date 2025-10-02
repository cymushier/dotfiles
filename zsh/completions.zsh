
# Completions and fzf wiring

autoload -Uz compinit && compinit -C
zmodload -i zsh/complist

# fzf integration if present
if command -v fzf >/dev/null 2>&1; then
  # History search: Ctrl-r
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git 2>/dev/null || rg --files 2>/dev/null || find . -type f 2>/dev/null'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

  # Optional: fzf keybindings (installed by package manager or brew)
  [[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh
fi
