. "$HOME/.cargo/env"

# nvm is lazy-loaded from .zshrc -- do not source nvm.sh here.
# (.zshenv runs for *every* zsh, including scripts; sourcing nvm here cost ~280ms per shell.)
export NVM_DIR="$HOME/.nvm"
