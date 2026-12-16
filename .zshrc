# Personal tools from ~/.config/nix/flake.nix.
path=("$HOME/.nix-profile/bin" $path)

# direnv config (nix-direnv) lives in this repo.
export DIRENV_CONFIG="$HOME/Develop/dot-files/.config/direnv"

export ZSH="$HOME/.oh-my-zsh"
# Prompt is Starship (initialised at the end of this file), not an oh-my-zsh theme.
ZSH_THEME=""
plugins=(git)
source $ZSH/oh-my-zsh.sh

# When MacOS run specific config
if [[ `uname` == "Darwin" ]]; then
  # fzf
  [ -f ~/.fzf.mac.zsh ] && source ~/.fzf.mac.zsh
else
  # keychain
  eval $(keychain --eval --quiet --confhost id_ed25519)
  
  # fzf
  [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
fi

# initialise completions with ZSH's compinit
autoload -Uz compinit && compinit

# aliases
alias dev="cd $HOME/Develop"

# go
if command -v go &> /dev/null; then
  export PATH=$PATH:$(go env GOPATH)/bin
fi

# bun completions
[ -s "/Users/brunoalmeida/.bun/_bun" ] && source "/Users/brunoalmeida/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# direnv: load project environments on cd
if command -v direnv &> /dev/null; then
  emulate zsh -c "$(direnv hook zsh)"
fi
# claude code: native install (not brew) puts the binary in ~/.local/bin
export PATH="$HOME/.local/bin:$PATH"

# Prompt: config lives in this repo; keep this last so it sees the final PATH.
export STARSHIP_CONFIG="$HOME/Develop/dot-files/.config/starship/starship.toml"
if command -v starship &> /dev/null; then
  eval "$(starship init zsh)"
fi
