#!/bin/bash

CURR_BRANCH="${1:-}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)" || exit 0
if [[ -z "$CURR_BRANCH" || $# -gt 2 || ( $# -eq 2 && "$2" != "--force" ) ]]; then
	echo "Usage: $0 <branch> [--force]" >&2
	exit 0
fi

source "$SCRIPT_DIR/loadConfig.sh" || exit 0
load_hearthstone_root "$SCRIPT_DIR" || exit 0
PROJECT_PATH="$HEARTHSTONE_ROOT/$CURR_BRANCH/Pegasus/Client"
EDITOR_PATH="$PROJECT_PATH/Assets/Editor"
DESTINATION="$EDITOR_PATH/RefreshOnPlay.cs"
FORCE_FLAG=""

if [[ ! -d "$PROJECT_PATH" ]]; then
	echo "Project path not found: $PROJECT_PATH" >&2
	exit 0
elif [[ ! -d "$EDITOR_PATH" ]]; then
	echo "Editor directory not found: $EDITOR_PATH" >&2
	exit 0
fi

if [[ "${2:-}" == "--force" ]]; then
	FORCE_FLAG="-f"
else
	FORCE_FLAG="-n"
fi

cp "$FORCE_FLAG" "$SCRIPT_DIR/RefreshOnPlay.cs" "$DESTINATION"
