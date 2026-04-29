# If not running interactively, don't do anything
case $- in
  *i*) ;;
  *) return ;;
esac

# --------------------
# ls / grep colors (BSD-safe)
# --------------------

if command -v gdircolors >/dev/null 2>&1; then
  eval "$(gdircolors)"
elif command -v dircolors >/dev/null 2>&1; then
  eval "$(dircolors)"
fi

# macOS ls does not support --color
if ls --color=auto >/dev/null 2>&1; then
  alias ls='ls --color=auto'
else
  alias ls='ls -G'
fi

alias grep='grep --color=auto'


# ls aliases

alias l='ls -alF'
alias la='ls -A'
alias ll='ls -CF'

# Completion system (bash native)

if [[ -r /opt/homebrew/etc/profile.d/bash_completion.sh ]]; then
  source /opt/homebrew/etc/profile.d/bash_completion.sh
elif [[ -r /usr/local/etc/profile.d/bash_completion.sh ]]; then
  source /usr/local/etc/profile.d/bash_completion.sh
elif [[ -r /etc/bash_completion ]]; then
  source /etc/bash_completion
fi

# NVM (macOS-friendly)

export NVM_DIR="$HOME/.nvm"

if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  source "$NVM_DIR/nvm.sh"
fi

# Git aliases

alias g='git'
alias ga='git add --all'
alias gs='git status'
alias gcm='git commit -m'
alias t='tmux'
alias gti='cd ~/Documents/code/capstone/itag_companion/'

# vi -> nvim

vi() {
  if [[ $# -eq 0 ]]; then
    command nvim .
  else
    command nvim "$@"
  fi
}

# Prompt
PS1='\w\$ '
