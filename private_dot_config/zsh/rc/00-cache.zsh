typeset -g _ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
mkdir -p "$_ZSH_CACHE_DIR"

# _cache_source <cache-name> <command> <arguments...>
# Rebuild only when the executable changes, then source the generated code.
_cache_source() {
  local cache_name=$1 command_name=$2
  shift 2

  local command_path cache_file cache_tmp
  command_path=${commands[$command_name]:-${commands[${command_name:t}]}}
  [[ -x $command_path ]] || return 0

  cache_file="$_ZSH_CACHE_DIR/${cache_name}.zsh"
  if [[ ! -s $cache_file || $command_path -nt $cache_file ]]; then
    cache_tmp="${cache_file}.tmp.$$"
    "$command_path" "$@" >| "$cache_tmp" || {
      rm -f "$cache_tmp"
      return 1
    }
    mv -f "$cache_tmp" "$cache_file"
  fi

  source "$cache_file"
}
