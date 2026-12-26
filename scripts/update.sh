#!/usr/bin/env bash
# Moves a package to a version: downloads the files its cask or formula
# names, checks that the publish workflow of their repository built each from
# the version's tag, then writes the version and the checksums. Changes
# nothing if a check fails.
#
#   scripts/update.sh <package> [version]    the one of latest.sh by default
#
# needs: gh, signed in or with GH_TOKEN
set -euo pipefail

# shellcheck source=scripts/package.sh
source "$(dirname "$0")/package.sh" "${1:-}"

version=${2:-$(scripts/latest.sh "$package")}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+(-beta\.[0-9]+)?$ ]] || die "not a version: $version"
[[ $version != *-* || $betas == yes ]] || die "$package takes stable versions only: $version"

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
new=$dir/new.rb
current=$(current_version)
sed -E "/^ *(version|url) \"/s/${current//./\\.}/$version/g" "$file" >"$new"

# The files, by the order of their url, as their sha256 are.
names=$(sed -nE 's/^ *url "([^"]*)".*/\1/p' "$new" | sed "s/#{version}/$version/g" | sed 's|.*/||')
[[ -n $names ]] || die "no url in $file"
[[ $(wc -l <<<"$names") -eq $(grep -cE '^ *sha256 "' "$new") ]] || die "not one sha256 for each url in $file"

sums=
for name in $names; do
	gh release download "v$version" --repo "$repository" --pattern "$name" --dir "$dir/files"
	gh attestation verify "$dir/files/$name" --repo "$repository" \
		--signer-workflow "$repository/.github/workflows/publish.yml" \
		--source-ref "refs/tags/v$version" >/dev/null
	sum=$(shasum -a 256 "$dir/files/$name" | cut -d' ' -f1)
	echo "$name $sum"
	sums="$sums $sum"
done

awk -v sums="$sums" '
	BEGIN { split(sums, sum, " ") }
	/^ *sha256 "/ { sub(/"[^"]*"/, "\"" sum[++n] "\"") }
	{ print }
' "$new" >"$dir/done.rb"
cat "$dir/done.rb" >"$file"
echo "$file: $version"
