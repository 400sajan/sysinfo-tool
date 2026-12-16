#!/usr/bin/env bash
# Install sysinfo to /usr/local/bin (or PREFIX/bin)
set -euo pipefail
PREFIX="${PREFIX:-/usr/local}"
DIR="$(cd "$(dirname "$0")" && pwd)"
install -Dm755 "$DIR/bin/sysinfo" "$PREFIX/bin/sysinfo"
echo "Installed to $PREFIX/bin/sysinfo"
