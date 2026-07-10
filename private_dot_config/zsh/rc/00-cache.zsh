# Eval caching system — caches tool init output to avoid re-running evals on every shell start
# Cache invalidates automatically when tool version changes

# Cache directory
_ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
[[ -d "$_ZSH_CACHE_DIR" ]] || mkdir -p "$_ZSH_CACHE_DIR" 2>/dev/null

# _cache_eval <tool_path_or_name> <tool_args...>
# Caches the output of `tool args...` and sources from cache on subsequent runs.
# Invalidates cache when tool version changes.
# Usage: _cache_eval fzf --zsh
#        _cache_eval zoxide init --cmd cd zsh
_cache_eval() {
  local tool="$1"
  shift
  local tool_name="${tool##*/}"
  local cache_file="$_ZSH_CACHE_DIR/${tool_name}-init.zsh"
  local version_file="$_ZSH_CACHE_DIR/${tool_name}-version"

  # Resolve command path (handle bare names like "fzf" or full paths)
  local tool_path
  tool_path="$(command -v "$tool" 2>/dev/null)" || return 0

  # Get current version
  local current_version
  current_version="$("$tool_path" --version 2>/dev/null | head -1)"

  # Check if cache is valid
  if [[ -s "$cache_file" && -s "$version_file" ]]; then
    local cached_version
    cached_version="$(<"$version_file")"
    if [[ "$current_version" == "$cached_version" ]]; then
      source "$cache_file"
      return 0
    fi
  fi

  # Generate new cache
  local output
  output="$("$tool_path" "$@" 2>/dev/null)"
  if [[ -n "$output" ]]; then
    printf '%s\n' "$output" > "$cache_file"
    printf '%s\n' "$current_version" > "$version_file"
    eval "$output"
  fi
}
