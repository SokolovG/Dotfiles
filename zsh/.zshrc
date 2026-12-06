export ZSH_COMPDUMP="$HOME/.cache/.zcompdump"
mkdir -p "$HOME/.cache"

# --- Powerlevel10k instant prompt ---
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- Oh My Zsh ---
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

plugins=(
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-history-substring-search
  web-search
  history
  git
  z
  copyfile
  copypath
  docker
  colored-man-pages
  extract
  sudo
)

source $ZSH/oh-my-zsh.sh

# --- History ---
HISTFILE=$HOME/.zhistory
HISTSIZE=1000
SAVEHIST=1000
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

# --- Environment ---
export EDITOR="nvim"
export TERM_PROGRAM="alacritty"
export VIRTUAL_ENV_DISABLE_PROMPT=1

# --- PATH ---
export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"

# --- macOS only ---
if [[ "$OSTYPE" == darwin* ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
  P10K_THEME=/opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
  alias aero-restart='killall AeroSpace && sleep 1 && open -a AeroSpace'
  alias aero-start='open -a AeroSpace'
fi

# --- Tool integrations (each only if installed for this user) ---
[ -s "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
export PATH="$HOME/.npm-global/bin:$PATH"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# --- Aliases ---
alias git='LANG=en_US.UTF-8 git'
alias ll="ls -lah"
alias ls="eza --icons=always"
alias gs="git status"
alias gp="git push"
alias addalias='nvim ~/.zshrc'
alias short='glow SHORTCARTS.md'
alias homelab-backup='scp -r homelab:/tmp/backups ~/coding/services'
alias lecture='python3 ~/uni/tools/lecture.py'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'

# --- Functions ---
help() {
    echo "homelab-backup - for backup from homelab server"
    echo "lecture - for start lecture pipeline"
}

# --- Prompt theme ---
source "${P10K_THEME:-$HOME/.local/share/powerlevel10k/powerlevel10k.zsh-theme}"  # Linux: cloned by install.sh
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- This machine and user only: secrets, Java, LM Studio, oMLX, headroom ---
# Not in git. Each user keeps their own ~/.zshrc.local.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
alias hermes='HERDR_AGENT=hermes hermes'
