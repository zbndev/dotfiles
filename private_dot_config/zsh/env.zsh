typeset -gU path PATH

export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim

export GOTELEMETRY=off
export GOPATH="${GOPATH:-$HOME/go}"

export BUN_INSTALL="${XDG_DATA_HOME:-$HOME/.local/share}/bun"
export BUN_INSTALL_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/bun"

if [[ -x /opt/codex-desktop/resources/node-runtime/bin/node ]]; then
  export CODEGRAPH_NODE_BIN=/opt/codex-desktop/resources/node-runtime/bin/node
fi

path=(
  "$HOME/.local/bin"(N-/)
  "$BUN_INSTALL/bin"(N-/)
  "$HOME/.cargo/bin"(N-/)
  "$GOPATH/bin"(N-/)
  $path
)
