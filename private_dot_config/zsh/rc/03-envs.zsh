export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export PAGER="less -R"
export ERL_AFLAGS="-kernel shell_history enabled"
export THEFUCK_EXCLUDE_RULES=fix_file

# if (( $+commands[pass] )); then
#   export ZAI_API_KEY="$(pass show my/zai)"
#   export GITHUB_PERSONAL_ACCESS_TOKEN="$(pass show my/github_token)"
# fi
