
# Codespaces-specific tweaks

if [[ -n "${CODESPACES:-}" || -n "${GITHUB_CODESPACES:-}" ]]; then
  export CLICOLOR=1
  export GIT_EDITOR="code -w"
  # Make temp files local to workspace
  export TMPDIR="${TMPDIR:-/tmp}"

  # Improve GIT performance for huge repos (optional)
  git config --global --type bool feature.manyFiles true 2>/dev/null || true
fi
