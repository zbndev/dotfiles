#!/bin/sh
# Step by number, even when the neighboring workspace has not been created yet.
workspace=$(
    umbriel workspaces --json |
        jq -er --arg action "$1" '
            .[] | select(.focused and .named)
            | select($action == "workspace-switch" or .focused_window != null)
            | .name | select(test("^[1-9][0-9]*$"))
        '
) || exit 0

target=$((workspace + $2))
[ "$target" -ge 1 ] || exit 0
exec umbriel msg "$1" "$target" --create
