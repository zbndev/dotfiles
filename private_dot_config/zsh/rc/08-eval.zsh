if [[ -t 0 && -t 1 ]] && (( $+commands[fzf] )); then
  _cache_source fzf-zsh fzf --zsh
fi

if (( $+commands[zoxide] )); then
  _cache_source zoxide-zsh zoxide init --cmd cd zsh
fi

if (( $+commands[starship] )); then
  _cache_source starship-zsh starship init zsh
fi

if [[ -f ~/.dircolors ]] && (( $+commands[dircolors] )); then
  typeset dircolors_cache="$_ZSH_CACHE_DIR/dircolors-zsh.zsh"
  if [[ ! -s $dircolors_cache || ~/.dircolors -nt $dircolors_cache || $commands[dircolors] -nt $dircolors_cache ]]; then
    dircolors -b ~/.dircolors >| "$dircolors_cache"
  fi
  source "$dircolors_cache"
  export ZLS_COLORS=$LS_COLORS
fi

zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

if (( $+commands[atuin] )); then
  _cache_source atuin-zsh atuin init zsh
fi

fuck() {
  unset -f fuck
  (( $+commands[thefuck] )) || {
    print -u2 'thefuck is not installed'
    return 127
  }
  eval "$(thefuck --alias fuck 2>/dev/null)"
  fuck "$@"
}
