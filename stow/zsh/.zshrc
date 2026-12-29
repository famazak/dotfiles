# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export PATH="/Users/zakfama/.local/bin:$PATH"
export PATH="$PATH:$HOME/scripts/shell"

# Path to your oh-my-zsh installation.
export ZSH="/Users/$USER/.oh-my-zsh"

ZSH_THEME="robbyrussell"


plugins=(
	git
	zsh-syntax-highlighting
	zsh-autosuggestions
	fast-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

alias ew='ssh edward@edward.local'
alias nano='/usr/local/bin/nano'
alias lg='lazygit'
alias nv='nvim'
alias nvf='nvim $(fzf)'
alias t='tmux new'
alias c='clear'
alias gp='git pull'
alias gcm='git checkout master'
alias nb='git checkout -b'
alias hu='mise upgrade && uv tool upgrade --all && brew update && brew upgrade --cask --greedy && brew bundle dump --file=~/dotfiles/Brewfile --force'
alias ll='eza --long --header --group --git --modified --color-scale --all --icons'
alias llt='eza --long --tree --header --group --git --modified --color-scale --all --level=2 --icons'
export BAT_THEME="base16"

autoload -U +X compinit && compinit
autoload -U +X bashcompinit && bashcompinit
source ~/.dbt-completion.bash

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/usr/local/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/usr/local/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/usr/local/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/usr/local/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export HOMEBREW_NO_AUTO_UPDATE=1
eval "$(/Users/zakfama/.local/bin/mise activate zsh)"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

EDITOR=nvim
VISUAL=nvim

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

. "$HOME/.cargo/env"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
eval "$(uv generate-shell-completion zsh)"
eval "$(uvx --generate-shell-completion zsh)"
