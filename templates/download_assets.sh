#!/usr/bin/env bash
# Download the large files this repo needs (model weights, maps, datasets) from a GitHub Release.
#
# Setup (once per repo):
#   1. Copy this file to <repo>/scripts/download_assets.sh and set REPO and TAG below.
#   2. Add the DEST folder to .gitignore with a leading slash (default: /assets/).
#   3. Commit assets.sha256 at the repo root, one line per file:  <sha256>  <file name>
#
# Run:            ./scripts/download_assets.sh        (Linux, macOS, Git Bash on Windows)
# Private repo:   on your own dev machine, `gh auth login` once. On a robot or a shared/customer
#                 machine, don't log in: export a temporary read-only GH_TOKEN for this run.
#
# Publish new or changed files:
#   sha256sum yolo.onnx map.pgm > assets.sha256
#   gh release create assets-v2 yolo.onnx map.pgm -R "$REPO" --latest=false --notes "what changed"
#   then set TAG="assets-v2" and commit assets.sha256 + this script in the same PR as the code.

set -euo pipefail

REPO="ENTECH-Industrial-Solution/<repo>"   # owner/name
TAG="assets-v1"                            # pinned: never "latest"
DEST="assets"                              # relative to the repo root

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$ROOT/assets.sha256"
cd "$ROOT"

if [ ! -f "$MANIFEST" ]; then
  echo "error: $MANIFEST not found" >&2
  exit 1
fi
mkdir -p "$DEST"

sha_ok() {  # sha_ok <sha256> <path>
  if command -v sha256sum >/dev/null 2>&1; then
    echo "$1  $2" | sha256sum -c --status
  else
    echo "$1  $2" | shasum -a 256 -c --status
  fi
}

download() {  # download <file name>
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    gh release download "$TAG" -R "$REPO" -p "$1" -D "$DEST" --clobber
  else
    # Without gh this only works for public repos.
    curl -fL --retry 3 -o "$DEST/$1" "https://github.com/$REPO/releases/download/$TAG/$1"
  fi
}

failed=0
# `|| [ -n ... ]` keeps a last line that has no newline.
while read -r sum name || [ -n "${sum:-}" ]; do
  sum="${sum%$'\r'}"    # manifest saved with CRLF
  name="${name%$'\r'}"
  name="${name#\*}"      # sha256sum binary mode writes "*name"
  [ -z "${sum:-}" ] && continue
  [[ "$sum" == \#* ]] && continue
  file="$DEST/$name"

  if [ -f "$file" ] && sha_ok "$sum" "$file"; then
    echo "ok          $name"
    continue
  fi

  echo "downloading $name ($TAG)"
  if ! download "$name"; then
    echo "error: could not download $name (private repo? run: gh auth login)" >&2
    failed=1
    continue
  fi

  if sha_ok "$sum" "$file"; then
    echo "ok          $name"
  else
    echo "error: checksum mismatch for $name (wrong TAG or file changed in the release?)" >&2
    failed=1
  fi
done < "$MANIFEST"

exit "$failed"
