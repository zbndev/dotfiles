_antidote_load_manifest \
  "$ZDOTDIR/plugins-post.txt" \
  "$_ZSH_CACHE_DIR/antidote-post.zsh"

# zsh-autopair owns Backspace after loading.
bindkey '^H' backward-kill-word
