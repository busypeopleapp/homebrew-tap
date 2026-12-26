# shellcheck shell=bash disable=SC2034
# The command line app. What each of these is for: scripts/package.sh.
repository=busypeopleapp/cli
kind=formula
file=Formula/bp.rb
betas=no

check_installed() {
	brew test busypeopleapp/tap/bp &&
		"$(brew --prefix busypeopleapp/tap/bp)/bin/bp" version | grep -qxF "Version: v$2"
}
