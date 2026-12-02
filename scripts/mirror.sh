#!/usr/bin/env bash
# Rebuild <id>/design/ from the upstream commit and folder named in sources.json.
#
#   scripts/mirror.sh <id>      one board
#   scripts/mirror.sh --all     every board
#
# The folder is copied exactly as GitHub's archive of that commit holds it,
# less any empty folder, which git cannot hold:
# nothing is added, removed or edited. Licences and attribution live beside
# design/, never inside it. Needs bash, curl, jq and unzip.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
sources="$root/sources.json"

mirror() {
  local id="$1" upstream commit path owner_repo tmp src
  upstream="$(jq -er --arg id "$id" '.boards[] | select(.id == $id) | .upstream' "$sources")" || {
    echo "mirror: no board with id '$id' in sources.json" >&2
    return 1
  }
  commit="$(jq -er --arg id "$id" '.boards[] | select(.id == $id) | .commit' "$sources")"
  path="$(jq -er --arg id "$id" '.boards[] | select(.id == $id) | .path' "$sources")"
  [[ "$commit" =~ ^[0-9a-f]{40}$ ]] || { echo "mirror: $id: commit must be a full SHA" >&2; return 1; }
  owner_repo="${upstream#https://github.com/}"

  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' RETURN
  curl -sSfL -o "$tmp/archive.zip" "https://codeload.github.com/$owner_repo/zip/$commit"
  unzip -q "$tmp/archive.zip" -d "$tmp/x"
  # GitHub wraps the archive in one <repo>-<sha>/ folder
  src="$(find "$tmp/x" -mindepth 1 -maxdepth 1 -type d)/$path"
  [[ -d "$src" ]] || { echo "mirror: $id: '$path' is not a folder at $commit" >&2; return 1; }

  rm -rf "$root/$id/design"
  mkdir -p "$root/$id"
  cp -R "$src" "$root/$id/design"
  # git cannot hold an empty folder (an unfetched submodule shows as one), so
  # drop them here too and the working tree matches what a clone holds
  find "$root/$id/design" -depth -type d -empty -delete
  echo "mirror: $id <- $owner_repo@${commit:0:12}:$path ($(find "$root/$id/design" -type f | wc -l | tr -d ' ') files)"
}

case "${1:-}" in
  --all) for id in $(jq -r '.boards[].id' "$sources"); do mirror "$id"; done ;;
  "" | -h | --help) sed -n '2,10p' "$0"; exit 64 ;;
  *) mirror "$1" ;;
esac
