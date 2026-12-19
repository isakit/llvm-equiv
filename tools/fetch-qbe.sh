#!/bin/bash
# Checks out and builds the revision of QBE that the checks are about in
# external/qbe.
#
# Usage: tools/fetch-qbe.sh

set -euo pipefail

revision=180d2eb4157b706dc480bce50ff6d03a65ec334b
root=$(cd "$(dirname "$0")/.." && pwd)
dir=$root/external/qbe

if [ ! -d "$dir/.git" ]; then
    git clone --no-checkout git://c9x.me/qbe.git "$dir"
fi
git -C "$dir" fetch origin "$revision"
git -C "$dir" checkout --quiet "$revision"
make -C "$dir" qbe
