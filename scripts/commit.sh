#!/usr/bin/env bash
# Commits a package's cask or formula, as changed in this folder, to main
# through GitHub's API: GitHub signs such a commit. Refused if the file
# changed on main meanwhile.
#
#   scripts/commit.sh <package>
#
# needs: GH_TOKEN (the release bot's token, which the rules of main let
# through), GITHUB_REPOSITORY
set -euo pipefail

# shellcheck source=scripts/package.sh
source "$(dirname "$0")/package.sh" "${1:-}"

changed=$(git diff --name-only HEAD)
[[ $changed == "$file" ]] || die "expected a change of $file only, not: ${changed:-nothing}"

gh api --method PUT "repos/$GITHUB_REPOSITORY/contents/$file" \
	-f branch=main \
	-f message="feat: $package v$(current_version)" \
	-f sha="$(git rev-parse "HEAD:$file")" \
	-f content="$(base64 <"$file" | tr -d '\n')" \
	--jq '"\(.commit.html_url) signed: \(.commit.verification.verified)"'
