#!/bin/bash

set -euo pipefail

SKILLS_ROOT=$(realpath "$(dirname "$0")")

# link_skills <root> <suffix>
# Ensures <root> exists, then symlinks $SKILLS_ROOT/skills -> <root>/<suffix>.
# If something already exists at the target, warn and skip.
link_skills() {
	local root="$1"
	local suffix="$2"
	local source="$SKILLS_ROOT/skills"
	local target="$root/$suffix"

	mkdir -p "$root"

	if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
		echo "Already linked $target -> $source"
		return
	fi

	if [ -e "$target" ] || [ -L "$target" ]; then
		echo "WARNING: $target already exists, skipping" >&2
		return
	fi

	ln -s "$source" "$target"
	echo "Linked $target -> $source"
}

link_skills ~/.claude skills
link_skills ~/.agents skills
