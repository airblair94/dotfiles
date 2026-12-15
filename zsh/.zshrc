source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt share_history
setopt hist_ignore_dups
setopt hist_expire_dups_first
setopt hist_find_no_dups
setopt no_beep
setopt inc_append_history

bindkey '^K' up-line-or-history
bindkey '^J' down-line-or-history

export SPACESHIP_CONFIG="$HOME/.config/spaceship.zsh"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Set personal aliases, overriding those provided by Oh My Zsh libs,
alias ls='ls --color=auto'
alias n='nvim'

if [[ "$OSTYPE" == 'linux-gnu' ]]; then
  # In Linux
  # Initialize plugins
  source /usr/lib/spaceship-prompt/spaceship.zsh
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

  # Initialize nvm
  . /usr/share/nvm/init-nvm.sh
  export SSH_AUTH_SOCK="~/.1password/agent.socket"

  # Podman socket setup
  export DOCKER_HOST="unix:///run/user/1000/podman/podman.sock"

  # Setting personal env variables
  export ANTHROPIC_API_KEY_PERSONAL=$ANTHROPIC_API_KEY_PERSONAL
  export LINEAR_API_KEY=$LINEAR_API_KEY

elif [[ $OSTYPE == "darwin"* ]]; then
  # Initialize spaceship-prompt
  source /opt/homebrew/opt/spaceship/spaceship.zsh
  source /opt/homebrew/opt/zsh-syntax-highlighting/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  # initialize nvm
  export NVM_DIR="$HOME/.nvm"
    [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
    [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion
  export PYENV_ROOT="$HOME/.pyenv"
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init --path)"
  eval "$(pyenv init -)"

  # Setting work env variables
  export JIRA_BASE=$ATLASSIAN_SITE_URL
  export JIRA_USER=$ATLASSIAN_USER_EMAIL
  export JIRA_TOKEN=$ATLASSIAN_API_TOKEN

  # Corporate CA (Netskope) for Node-based tools
  export NODE_EXTRA_CA_CERTS=$HOME/.certs/netskope-chain.pem
fi

if [[ -r "$HOME/.local/share/deja/init.zsh" ]]; then
  source "$HOME/.local/share/deja/init.zsh"
else
  eval "$(deja init zsh)"
fi

