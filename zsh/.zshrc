autoload -U colors && colors

# for nvm (node manager)
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

export PATH="/usr/local/bin:/usr/local/sbin:~/bin:$PATH"
export PATH="/opt/metasploit-framework/bin:$PATH"

# dir aliases
alias htb='cd ~/dev/htb'
alias ctf='cd ~/dev/ctfs'

# git aliases
git config --global alias.rb "for-each-ref --count=30 --sort=-committerdate refs/heads/ --format='%(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) (%(color:green)%(committerdate:relative)%(color:reset))'"

# generate lowercase uuid and copy to clipboard
# note the single quote escape https://unix.stackexchange.com/a/8041 *not using awk anymore 
# but still good to know
# alias uuid='uuidgen | tr A-F a-f | tr -d '\n' | tee >(pbcopy)'

newuuid () {
 uuidgen | tr A-F a-f | tr -d '\n' | tee >(pbcopy)
}
autoload bashcompinit && bashcompinit

# Load version control information
autoload -Uz vcs_info
precmd() { vcs_info }

# Format the vcs_info_msg_0_ variable
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' stagedstr '|'
zstyle ':vcs_info:*' unstagedstr '|'
zstyle ':vcs_info:git:*' formats "%F{240}%b%f %F{53}%u%f%F{2}%c%f"

# Set up the prompt (with git branch name)
setopt PROMPT_SUBST
RPROMPT=\$vcs_info_msg_0_


# PROMPT SETTINGS
# to color a segment, surround it like %F{green}stuff%f
PROMPT='%F{51}%~%f %F{221}$%f '

export GOPATH=$HOME/go-workspace
export GOROOT=/usr/local/go
export PATH=$PATH:$GOPATH/bin
export PATH=$PATH:$GOROOT/bin

# pyenv
alias brew='env PATH="${PATH//$(pyenv root)\/shims:/}" brew'

export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# for direnv setup
eval "$(direnv hook zsh)"
# for ruby env
eval "$(rbenv init - zsh)"

# Added by Amplify CLI binary installer
export PATH="$HOME/.amplify/bin:$PATH"
export PATH=/Users/carter/.meteor:$PATH

# pnpm
export PNPM_HOME="/Users/carter/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=/Users/carter/.meteor:$PATH

# bun completions
[ -s "/Users/carter/.bun/_bun" ] && source "/Users/carter/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
# postgres
export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/carter/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/carter/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/carter/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/carter/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export JAVA_HOME=$(/usr/libexec/java_home -v 1.8)


. "$HOME/.local/bin/env"

eval "$(uv generate-shell-completion zsh)"

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

path=('/Users/carter/.juliaup/bin' $path)
export PATH

# <<< juliaup initialize <<<
