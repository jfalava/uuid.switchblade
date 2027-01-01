#!/usr/bin/env bash
# Build or test the plugin against a pinned Switchblade checkout.
#
#   scripts/plugin.sh build   write plugin.wasm
#   scripts/plugin.sh test    run the unit tests
#
# Needs git, Blood 0.0.30, Clang 16+ (18+ on non-Windows AArch64) and wasm-ld.
set -euo pipefail

SWITCHBLADE_COMMIT="590f20cdbc3742c1ea0565e962f1ef3ad707f810"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDK="$ROOT/.build/switchblade"

if [ ! -d "$SDK/.git" ]; then
  git clone --quiet --filter=blob:none --no-checkout https://github.com/anomalyco/switchblade "$SDK"
fi
if ! git -C "$SDK" cat-file -e "$SWITCHBLADE_COMMIT^{commit}" 2>/dev/null; then
  git -C "$SDK" fetch --quiet origin
fi
git -C "$SDK" checkout --quiet --detach "$SWITCHBLADE_COMMIT"

export SWITCHBLADE_BLOOD="${SWITCHBLADE_BLOOD:-$HOME/.blood/toolchains/v0.0.30/blood}"

case "${1:-}" in
  build)
    bash "$SDK/scripts/build-plugin.sh" "$ROOT"
    ;;
  test)
    stage="$(mktemp -d)"
    trap 'rm -rf "$stage"' EXIT
    mkdir "$stage/plugin" "$stage/uuid-generator"
    cp "$SDK"/libs/plugin/*.blood "$stage/plugin/"
    sed 's|libs/plugin/|plugin/|g' "$SDK/libs/plugin/package.blood" > "$stage/plugin/package.blood"
    cp "$ROOT"/*.blood "$stage/uuid-generator/"
    echo 'Workspace { members: ["plugin", "uuid-generator"] }' > "$stage/workspace.blood"
    cd "$stage"
    "$SWITCHBLADE_BLOOD" test uuid-generator
    ;;
  *)
    echo "usage: scripts/plugin.sh build|test" >&2
    exit 2
    ;;
esac
