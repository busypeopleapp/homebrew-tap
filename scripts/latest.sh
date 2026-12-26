#!/usr/bin/env bash
# Prints the version of a package to install: the highest stable one, or, if
# the package takes betas, the highest beta until there is a stable one.
#
#   scripts/latest.sh <package>
#
# needs: gh, signed in or with GH_TOKEN
set -euo pipefail

# shellcheck source=scripts/package.sh
source "$(dirname "$0")/package.sh" "${1:-}"

versions=$(
	gh api "repos/$repository/releases?per_page=100" \
		--jq '.[] | select(.draft | not) | .tag_name' | sed -n 's/^v//p'
)
latest=$(grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' <<<"$versions" | sort -V | tail -1 || true)
if [[ -z $latest && $betas == yes ]]; then
	latest=$(grep -E '^[0-9]+\.[0-9]+\.[0-9]+-beta\.[0-9]+$' <<<"$versions" | sort -V | tail -1 || true)
fi
[[ -n $latest ]] || die "no release of $package found"
echo "$latest"
