#!/usr/bin/env bash
# Prints the version a package is at in this repository.
#
#   scripts/current.sh <package>
set -euo pipefail

# shellcheck source=scripts/package.sh
source "$(dirname "$0")/package.sh" "${1:-}"

current_version
