#!/usr/bin/env bash
#
#    __                          __
#   / /____ ___ ____  ___  ___ _/ /       This script is provided to you by https://github.com/ORG_NAME_GITHUB/PROJECT_NAME_GITHUB
#  / __/ -_) _ `/ _ \/ _ \/ _ `/ /        Copyright YEAR ORG_NAME <ORG_EMAIL>
#  \__/\__/\_, /\___/_//_/\_,_/_/         It is licensed under LICENSE_FULL_NAME
#         /___/                           Please report bugs and contribute back your improvements
#
#                                         Version: v0.1.0-SNAPSHOT
###################################
set -euo pipefail
shopt -s inherit_errexit || { echo >&2 "ERROR: inherit_errexit requires bash version >=4.4" && exit 1; }
unset CDPATH

if ! [[ -v scriptsDir ]]; then
	scriptsDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" >/dev/null && pwd 2>/dev/null)"
	readonly scriptsDir
	source "$scriptsDir/dirs.source.sh"
fi
sourceOnce "$dir_of_tegonal_scripts/qa/check-help-callable.sh"

function customCheckHelpCallable() {

	# shellcheck disable=SC2034   # is passed by name to checkHelpCallable
	local -ra scripts=(
		# remove the following line and replace by own files which use parse-arguments internally -- e.g. own release
		# files such shown after the following line:
		"$dir_of_tegonal_scripts/releasing/release-template.sh"
		#		"$scriptsDir/release.sh"
		#		"$scriptsDir/prepare-next-dev-cycle.sh"
	)
	checkHelpCallable scripts
}

${__SOURCED__:+return}
customCheckHelpCallable "$@"
