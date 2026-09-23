export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export PAGER="less -R"
export ERL_AFLAGS="-kernel shell_history enabled"
export THEFUCK_EXCLUDE_RULES=fix_file

export GITHUB_PERSONAL_ACCESS_TOKEN="${GITHUB_PERSONAL_ACCESS_TOKEN:-$(gh auth token 2>/dev/null)}"
# if (( $+commands[pass] )); then
#   export ZAI_API_KEY="$(pass show my/zai)"
#   export KIMI_API_KEY="$(pass show my/kimi)"
# fi
