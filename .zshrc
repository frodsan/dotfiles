eval "$(jump shell zsh)"

autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats '%b '

setopt PROMPT_SUBST
PROMPT='%F{green}%*%f %F{blue}%~%f %F{red}${vcs_info_msg_0_}%f$ '

autoload -Uz compinit && compinit
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# The Herdr desktop app sets HC_TERMINAL_ID. There, opencode hides its own tabs, which would
# show inside the Herdr tab. In other terminals it keeps them.
if [ -n "$HC_TERMINAL_ID" ]; then
  export OPENCODE_CLI_CONFIG_CONTENT='{"tabs":{"mode":"off"}}'
fi

if [ -f "$HOME/.zshrc.local" ]; then
  . "$HOME/.zshrc.local"
fi
