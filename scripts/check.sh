#!/usr/bin/env bash
# Prove that every <id>/design/ is byte-identical to its upstream folder at the
# pinned commit (every file, ignoring empty folders, which git cannot hold), and that every board in sources.json has its README and
# licences. Exits non-zero on the first difference. Needs bash, curl, jq,
# unzip and diff.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
sources="$root/sources.json"
status=0

for id in $(jq -r '.boards[].id' "$sources"); do
  upstream="$(jq -r --arg id "$id" '.boards[] | select(.id == $id) | .upstream' "$sources")"
  commit="$(jq -r --arg id "$id" '.boards[] | select(.id == $id) | .commit' "$sources")"
  path="$(jq -r --arg id "$id" '.boards[] | select(.id == $id) | .path' "$sources")"

  for need in "$id/README.md" "$id/licenses" "$id/design"; do
    [[ -e "$root/$need" ]] || { echo "check: $need is missing" >&2; status=1; }
  done

  tmp="$(mktemp -d)"
  curl -sSfL -o "$tmp/archive.zip" "https://codeload.github.com/${upstream#https://github.com/}/zip/$commit"
  unzip -q "$tmp/archive.zip" -d "$tmp/x"
  src="$(find "$tmp/x" -mindepth 1 -maxdepth 1 -type d)/$path"
  # Git cannot hold an empty folder, so one in the archive (an unfetched
  # submodule, as in bms-c1's library folders) has no copy here. The console's
  # import keeps files only, so dropping them changes nothing it imports.
  find "$src" -depth -type d -empty -delete
  if diff -r "$src" "$root/$id/design" >/dev/null; then
    echo "check: $id matches ${commit:0:12}:$path"
  else
    echo "check: $id differs from ${commit:0:12}:$path" >&2
    diff -rq "$src" "$root/$id/design" >&2 || true
    status=1
  fi
  rm -rf "$tmp"
done

exit "$status"
