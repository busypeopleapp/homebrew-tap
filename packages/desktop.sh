# shellcheck shell=bash disable=SC2034
# The desktop app. What each of these is for: scripts/package.sh.
repository=busypeopleapp/desktop
kind=cask
file=Casks/desktop.rb
betas=yes

check_installed() {
	local app=$1/BusyPeople.app
	[[ $(defaults read "$app/Contents/Info" CFBundleShortVersionString) == "$2" ]]
}
