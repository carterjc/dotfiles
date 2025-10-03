#### ── Shell options & basics ─────────────────────────────────────────
autoload -U colors && colors
bindkey -e # emac style bindings

setopt prompt_subst autocd extendedglob share_history inc_append_history

#### ── PATH helpers (idempotent) ──────────────────────────────────────
typeset -U path PATH                 # de-duplicate automatically
path_prepend() { [[ -d "$1" ]] && path=("$1" $path); }
path_append()  { [[ -d "$1" ]] && path=($path "$1"); }

path_prepend "/usr/local/bin"
path_prepend "/usr/local/sbin"
path_prepend "$HOME/bin"

#### ── Prompt & git info ──────────────────────────────────────────────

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

#### ── Completion (fast + cached) ─────────────────────────────────────
autoload -U compinit
zmodload zsh/complist
# zstyle ':completion:*' use-cache on
# zstyle ':completion:*' cache-path "$HOME/.zsh/cache"
# zstyle ':completion:*' menu select
# zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
# compinit -C # cached init; much faster after first run

#### ── Aliases ────────────────────────────────────────────────────────
alias htb='cd ~/dev/htb'
alias ctf='cd ~/dev/ctfs'
alias dev='cd ~/dev/src/github'

alias src='source ~/.zshrc'
alias rip='yt-dlp -x --audio-format mp3 --no-playlist -o "%(title)s.%(ext)s"'


# Git
git config --global alias.rb "for-each-ref --count=30 --sort=-committerdate refs/heads/ --format='%(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) (%(color:green)%(committerdate:relative)%(color:reset))'"

#### ── Functions ────────────────────────────────────────────────────────

# generate lowercase uuid and copy to clipboard
# note the single quote escape https://unix.stackexchange.com/a/8041 *not using awk anymore 
# but still good to know
# alias uuid='uuidgen | tr A-F a-f | tr -d '\n' | tee >(pbcopy)'
newuuid () { uuidgen | tr A-F a-f | tr -d '\n' | tee >(pbcopy); echo; }

#### ── nvm (lazy-loaded for speed) ────────────────────────────────────
_nvm_lazy_load() {
  unset -f node npm npx corepack nvm
  export NVM_DIR="$HOME/.nvm"
  local nvm_sh=
  for p in "/opt/homebrew/opt/nvm/nvm.sh" "/usr/local/opt/nvm/nvm.sh" "$NVM_DIR/nvm.sh"; do
    [[ -s "$p" ]] && nvm_sh="$p" && break
  done
  [[ -n "$nvm_sh" ]] && source "$nvm_sh"
  # If you *really* want nvm's bash completion, then uncomment the next 2 lines:
  # autoload -U bashcompinit && bashcompinit
  # [[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ]] && . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
}
node()     { _nvm_lazy_load; command node     "$@"; }
npm()      { _nvm_lazy_load; command npm      "$@"; }
npx()      { _nvm_lazy_load; command npx      "$@"; }
corepack() { _nvm_lazy_load; command corepack "$@"; }
nvm()      { _nvm_lazy_load; command nvm      "$@"; }

#### ── Language/toolchain env (guarded + lazy) ────────────────────────

# Go
export GOPATH="${GOPATH:-$HOME/go-workspace}"
[[ -d /usr/local/go ]] && export GOROOT="/usr/local/go"
path_append "$GOPATH/bin"
[[ -n "$GOROOT" ]] && path_append "$GOROOT/bin"

# Juliaup
path_prepend "$HOME/.juliaup/bin"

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

# postgres
export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"

#### ── Final touches/overrides ────────────────────────────────
[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env" # source env file

#### ── Final environment cleanups ─────────────────────────────────────
export PATH