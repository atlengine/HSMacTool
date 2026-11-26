#!/bin/bash

load_hearthstone_root() {
	local config_file="$1/config.ini"
	local line found=0
	HEARTHSTONE_ROOT=""

	if [[ ! -r "$config_file" ]]; then
		echo "Configuration file not readable: $config_file" >&2
		return 1
	fi

	while IFS= read -r line || [[ -n "$line" ]]; do
		case "$line" in
			""|\#*) continue ;;
			HEARTHSTONE_ROOT=*)
				if [[ $found -ne 0 ]]; then
					echo "Duplicate HEARTHSTONE_ROOT in $config_file" >&2
					return 1
				fi
				HEARTHSTONE_ROOT="${line#HEARTHSTONE_ROOT=}"
				found=1
				;;
			*)
				echo "Invalid configuration line in $config_file: $line" >&2
				return 1
				;;
		esac
	done < "$config_file"

	case "$HEARTHSTONE_ROOT" in
		'~') HEARTHSTONE_ROOT="$HOME" ;;
		'~/'*) HEARTHSTONE_ROOT="$HOME/${HEARTHSTONE_ROOT#\~/}" ;;
		/*) ;;
		*)
			echo "HEARTHSTONE_ROOT must be an absolute path or start with ~/ in $config_file" >&2
			return 1
			;;
	esac
}
