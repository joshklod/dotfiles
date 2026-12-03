#!/bin/sh
#
# ctags.sh - Wrapper for ctags for use as a git hook

command -v ctags >/dev/null 2>&1 &&
	{
		git ls-files -z -c --deduplicate --recurse-submodules &&
		git ls-files -z -o --exclude-standard
	} | xargs -0 ctags --exclude=.git -f .tags "$@" >/dev/null
