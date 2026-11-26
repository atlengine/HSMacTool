#!/bin/bash

CURR_BRANCH="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)" || exit 1
if [[ -z "$CURR_BRANCH" ]]; then
	echo "Usage: $0 <branch>" >&2
	exit 1
fi

source "$SCRIPT_DIR/loadConfig.sh" || exit 1
load_hearthstone_root "$SCRIPT_DIR" || exit 1
PROJECT_PATH="$HEARTHSTONE_ROOT/$CURR_BRANCH/Pegasus/Client"
EDITOR_PATH="$PROJECT_PATH/Assets/Editor"
DESTINATION="$EDITOR_PATH/RefreshOnPlay.cs"

if [[ ! -d "$PROJECT_PATH" ]]; then
	echo "Project path not found: $PROJECT_PATH" >&2
	exit 1
fi

if [[ ! -e "$DESTINATION" && ! -L "$DESTINATION" ]]; then
	mkdir -p "$EDITOR_PATH" || exit 1
	cp -n "$SCRIPT_DIR/RefreshOnPlay.cs" "$DESTINATION" || exit 1
fi
