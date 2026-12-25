# Environment
export LANG="en_US.UTF-8"
export EDITOR=nvim VISUAL=nvim

if [[ -n $XDG_RUNTIME_DIR ]]; then
  export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
  export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/docker.sock"
fi

# Oh My Zsh handles completion setup and caching.
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="eastwood"
plugins=(
  git
  sudo
  history-substring-search
)
source "$ZSH/oh-my-zsh.sh"

# Use Oh My Zsh's asynchronous Git helper with Eastwood's colors and path.
PROMPT=${PROMPT/git_custom_status/git_prompt_info}

# Apply the requested history limits after Oh My Zsh sets its defaults.
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
HISTORY_IGNORE='(ls|cd|pwd|exit|clear|reboot|history|cd -|cd ..)'
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_FIND_NO_DUPS
setopt HIST_VERIFY SHARE_HISTORY

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# Aliases
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias grep='grep --color=auto'
alias mkdir='mkdir -pv'
alias vim='nvim'

# Bind widgets once, after all plugins have loaded.
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# Keep syntax highlighting last.
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
