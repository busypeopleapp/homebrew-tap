# shellcheck shell=bash
# Reads what is specific to a package, for the other scripts, which source
# this file with the package's name. packages/<name>.sh sets:
#
#   repository    the GitHub repository whose releases it installs, tagged
#                 v1.2.3 (or v1.2.3-beta.4). Its publish.yml must give each
#                 file a build attestation.
#   kind          cask or formula
#   file          the cask or the formula, in this repository. Its version is
#                 a line of its own, which each url uses (#{version}), or is
#                 written in each url: Homebrew wants the first in a cask, the
#                 second in a formula. There is one sha256 for each url, in the
#                 same order.
#   betas         yes to take the last beta until there is a stable version
#   check_installed <apps' folder> <version>
#                 whether the version installed is the right one

package=${1:-}
die() {
	echo "$(basename "$0" .sh): $*" >&2
	exit 1
}

# current_version prints the version the cask or the formula is at.
current_version() {
	local current
	current=$(sed -nE 's/^  version "([^"]*)".*/\1/p' "$file")
	[[ -n $current ]] ||
		current=$(sed -nE 's|^ *url "[^"]*/releases/download/v([^/"]*)/.*|\1|p' "$file" | sort -u)
	[[ $current =~ ^[0-9][0-9A-Za-z.-]*$ ]] || die "not one version in $file"
	echo "$current"
}

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1
[[ $package =~ ^[a-z][a-z0-9-]*$ && -f packages/$package.sh ]] ||
	die "name a package: $(basename -s .sh packages/*.sh | xargs)"
repository='' kind='' file='' betas=no
# shellcheck source=packages/desktop.sh
source "packages/$package.sh"
