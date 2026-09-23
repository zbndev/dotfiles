typeset -gU path PATH

export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim

export GOTELEMETRY=off
export GOPATH="${GOPATH:-$HOME/go}"

# Shared with systemd --user and bash: BUN_INSTALL, NPM_CONFIG_PREFIX, PATH.
if [[ -r "$XDG_CONFIG_HOME/environment.d/10-dev.conf" ]]; then
  set -a
  source "$XDG_CONFIG_HOME/environment.d/10-dev.conf"
  set +a
fi

if [[ -x /opt/codex-desktop/resources/node-runtime/bin/node ]]; then
  export CODEGRAPH_NODE_BIN=/opt/codex-desktop/resources/node-runtime/bin/node
fi

path=(
  "$HOME/.local/bin"
  ${BUN_INSTALL:+$BUN_INSTALL/bin}
  "$HOME/.cargo/bin"(N-/)
  "$GOPATH/bin"(N-/)
  "$HOME/.lmstudio/bin"(N-/)
  $path
)
