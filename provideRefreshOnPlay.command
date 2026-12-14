#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)" || exit 1
source "$SCRIPT_DIR/loadConfig.sh" || exit 1
load_hearthstone_root "$SCRIPT_DIR" || exit 1

EMBED_REFRESH_SCRIPT="$SCRIPT_DIR/embedRefreshOnPlay.command"

if [[ ! -d "$HEARTHSTONE_ROOT" ]]; then
	echo "Hearthstone root not found: $HEARTHSTONE_ROOT" >&2
	exit 1
fi

if [[ ! -x "$EMBED_REFRESH_SCRIPT" || ! -r "$SCRIPT_DIR/RefreshOnPlay.cs" ]]; then
	echo "RefreshOnPlay script or source file is missing or inaccessible." >&2
	exit 1
fi

found=0
status=0
for branch_dir in "$HEARTHSTONE_ROOT"/*/; do
	[[ -d "${branch_dir}Pegasus/Client" ]] || continue
	found=1
	branch_name="${branch_dir%/}"
	branch_name="${branch_name##*/}"
	echo "Embedding RefreshOnPlay: $branch_name"
	if ! "$EMBED_REFRESH_SCRIPT" "$branch_name" --force; then
		echo "Failed to embed RefreshOnPlay: $branch_name" >&2
		status=1
	fi
done

if [[ $found -eq 0 ]]; then
	echo "No branch projects found in: $HEARTHSTONE_ROOT" >&2
	exit 1
fi

exit "$status"
