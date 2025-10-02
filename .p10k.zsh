
# Powerlevel10k config (baseline). Run `p10k configure` to customize.
# Icons require a Nerd Font in your local VS Code terminal.
typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(os_icon vcs dir virtualenv)
typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(status command_execution_time background_jobs time)
typeset -g POWERLEVEL9K_MODE='nerdfont-complete'
typeset -g POWERLEVEL9K_PROMPT_ADD_NEWLINE=true
typeset -g POWERLEVEL9K_VCS_MAX_INDEX_SIZE_DIRTY=-1
