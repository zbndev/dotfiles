typeset -g ANTIDOTE_INSTALL_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/antidote"
typeset -g ZSH_CACHE_DIR="$_ZSH_CACHE_DIR/oh-my-zsh"
mkdir -p "$ZSH_CACHE_DIR/completions"

if [[ ! -r "$ANTIDOTE_INSTALL_DIR/antidote.zsh" ]]; then
  print -u2 "Antidote is missing: $ANTIDOTE_INSTALL_DIR (run: chezmoi apply)"
fi

_antidote_load_manifest() {
  local manifest=$1 generated=$2
  local generated_tmp

  [[ -r "$ANTIDOTE_INSTALL_DIR/antidote.zsh" && -r $manifest ]] || return 0

  if [[ ! -s $generated || $manifest -nt $generated ]]; then
    generated_tmp="${generated}.tmp.$$"
    (
      source "$ANTIDOTE_INSTALL_DIR/antidote.zsh"
      antidote bundle < "$manifest"
    ) >| "$generated_tmp" || {
      rm -f "$generated_tmp"
      return 1
    }
    mv -f "$generated_tmp" "$generated"
  fi

  source "$generated"
}

typeset -gU fpath FPATH
fpath=(
  /usr/share/zsh/vendor-completions(N-/)
  /usr/local/share/zsh-completions(N-/)
  "$ZDOTDIR/completions"(N-/)
  "${XDG_DATA_HOME:-$HOME/.local/share}/zsh-completions/src"(N-/)
  ${BUN_INSTALL:+$BUN_INSTALL}(N-/)
  $fpath
)

if [[ -t 1 && -n ${KITTY_INSTALLATION_DIR:-} && -d "$KITTY_INSTALLATION_DIR/shell-integration/zsh" ]]; then
  fpath=("$KITTY_INSTALLATION_DIR/shell-integration/zsh" $fpath)
  autoload -Uz kitty-integration
  kitty-integration
  unfunction kitty-integration
fi

_antidote_load_manifest \
  "$ZDOTDIR/plugins-pre.txt" \
  "$_ZSH_CACHE_DIR/antidote-pre.zsh"

autoload -Uz compinit
typeset zcompdump="$_ZSH_CACHE_DIR/zcompdump"
typeset -a old_zcompdump=($zcompdump(N.mh+24))
if [[ -s $zcompdump && ${#old_zcompdump} == 0 ]]; then
  compinit -C -d "$zcompdump"
else
  compinit -d "$zcompdump"
  touch "$zcompdump"
fi
unset old_zcompdump

if [[ ! -s "$zcompdump.zwc" || $zcompdump -nt "$zcompdump.zwc" ]]; then
  zcompile "$zcompdump"
fi

if [[ -t 1 ]]; then
  if [[ -r "${XDG_STATE_HOME:-$HOME/.local/state}/caelestia/sequences.txt" ]]; then
    /usr/bin/cat "${XDG_STATE_HOME:-$HOME/.local/state}/caelestia/sequences.txt"
  fi

  mark_prompt_start() {
    printf '\e]133;A\e\\'
  }
  precmd_functions+=(mark_prompt_start)
fi
