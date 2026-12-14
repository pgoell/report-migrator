#!/usr/bin/env bash
# Download every manifest entry into .cache/ and check its sha256. Safe to rerun.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
manifest="$here/manifest.yaml"
cache="$here/.cache"
mkdir -p "$cache"

tmp=""
trap 'rm -f "$tmp"' EXIT

sha() { sha256sum "$1" | cut -d' ' -f1; }
matches() { [[ -f "$1" && "$(sha "$1")" == "$2" ]]; }
discard() {
  rm -f "$tmp"
  matches "$dest" "$want" || rm -f "$dest"
}

rows="$(awk '
  function row() { if (file != "") print file "\t" url "\t" sum }
  /^  - id: / { row(); file = ""; url = ""; sum = "" }
  /^    file: / { file = $2 }
  /^    url: / { url = $2 }
  /^    sha256: / { sum = $2 }
  END { row() }
' "$manifest")"
if [[ -z "$rows" ]]; then
  echo "No entries found in $manifest." >&2
  exit 1
fi

fail=0
while IFS=$'\t' read -r file url want; do
  dest="$cache/$file"
  if matches "$dest" "$want"; then
    echo "ok    $file (cached)"
    continue
  fi
  echo "get   $file"
  tmp="$(mktemp "$dest.XXXXXX")"
  if ! curl -fsSL --retry 3 -o "$tmp" "$url"; then
    echo "FAIL  $file: download failed" >&2
    discard
    fail=1
    continue
  fi
  got="$(sha "$tmp")"
  if [[ "$got" != "$want" ]]; then
    echo "FAIL  $file: sha256 mismatch" >&2
    echo "      want $want" >&2
    echo "      got  $got" >&2
    discard
    fail=1
    continue
  fi
  chmod 644 "$tmp"
  mv "$tmp" "$dest"
  echo "ok    $file"
done <<<"$rows"

if [[ $fail -ne 0 ]]; then
  echo "One or more files failed to download or did not match their sha256." >&2
  exit 1
fi
echo "All files in $cache match the manifest."
