#!/usr/bin/env bash
# Checks a package as it is in this folder, committed or not: the style of its
# cask or formula, then Homebrew's audit. The tap is put in Homebrew for the
# time of the check.
#
#   scripts/check.sh <package> [--install]
#
# With --install, also installs the package, checks it and uninstalls it,
# which quits an app that runs: for CI. Apps go to a temporary folder.
# Without, nothing changes on this computer.
set -euo pipefail

# shellcheck source=scripts/package.sh
source "$(dirname "$0")/package.sh" "${1:-}"

export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ENV_HINTS=1 HOMEBREW_NO_INSTALL_CLEANUP=1
name=busypeopleapp/tap/$package
tap=$(brew --repository)/Library/Taps/busypeopleapp/homebrew-tap
[[ ! -e $tap ]] || die "the tap is in Homebrew already: brew untap busypeopleapp/tap first"

tmp=$(mktemp -d)
installed=
cleanup() {
	[[ -z $installed ]] || brew uninstall "--$kind" "$name" || true
	rm -rf "$tap" "$tmp"
	rmdir "$(dirname "$tap")" 2>/dev/null || true
}
trap cleanup EXIT

# What this check trusts stays out of the user's own list.
export XDG_CONFIG_HOME=$tmp/config
mkdir -p "$tap" "$XDG_CONFIG_HOME"
for folder in Casks Formula audit_exceptions; do
	[[ ! -d $folder ]] || cp -R "$folder" "$tap/"
done
brew trust "--$kind" "$name"

brew style "$tap/$file"
brew audit "--$kind" --online "$name"

if [[ ${2:-} == --install ]]; then
	version=$(current_version)
	options=("--$kind")
	[[ $kind != cask ]] || options+=("--appdir=$tmp/apps")
	installed=yes
	brew install "${options[@]}" "$name"
	check_installed "$tmp/apps" "$version" || die "what is installed is not $package $version"
	brew uninstall "--$kind" "$name"
	installed=
fi
echo "check: $package ok"
