
# Minimal, fast prompt without frameworks.
setopt promptsubst

autoload -U colors && colors

git_prompt() {
  command -v git >/dev/null 2>&1 || return
  local b
  b=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return
  git diff --quiet --ignore-submodules HEAD 2>/dev/null
  local dirty=""
  if [[ $? -ne 0 ]]; then dirty="*"; fi
  echo " %F{green}(${b}${dirty})%f"
}

precmd() { :; }

PROMPT="%F{cyan}%n%f@%F{cyan}%m%f %F{yellow}%~%f$(git_prompt)
%(?.%# .%F{red}✖ %?%f %# )"
RPROMPT="%*"
