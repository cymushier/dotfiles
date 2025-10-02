
# Handy functions

mkcd() { mkdir -p "$1" && cd "$1"; }

# Extract archives easily
ex() {
  if [[ -f "$1" ]]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"   ;;
      *.tar.gz)    tar xzf "$1"   ;;
      *.bz2)       bunzip2 "$1"   ;;
      *.rar)       unrar x "$1"   ;;
      *.gz)        gunzip "$1"    ;;
      *.tar)       tar xf "$1"    ;;
      *.tbz2)      tar xjf "$1"   ;;
      *.tgz)       tar xzf "$1"   ;;
      *.zip)       unzip "$1"     ;;
      *.7z)        7z x "$1"      ;;
      *)           echo "'$1' cannot be extracted" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Pretty print JSON
pjson() { python - <<'PY' "$@"
import json,sys
print(json.dumps(json.load(sys.stdin), indent=2))
PY
}

# Git branch name quickly
gb() { git rev-parse --abbrev-ref HEAD 2>/dev/null; }

# Fast HTTP server
serve() { python3 -m http.server "${1:-8000}"; }
