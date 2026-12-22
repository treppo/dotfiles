#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

latest_tag() {
  local repo="$1"
  curl -sSf -H "Accept: application/vnd.github+json" \
    "https://api.github.com/repos/${repo}/releases/latest" | jq -r '.tag_name'
}

prefetch_hash() {
  local url="$1"
  nix store prefetch-file --json "$url" | jq -r '.hash'
}

replace_version_and_hashes() {
  local file="$1"
  local version="$2"
  shift 2
  python3 - "$file" "$version" "$@" <<'PY'
import re, sys
path, version, *pairs = sys.argv[1:]
text = open(path).read()
text = re.sub(r'version = "[^"]+";', f'version = "{version}";', text, count=1)
for old_hash, new_hash in zip(pairs[0::2], pairs[1::2]):
    if old_hash != new_hash:
        text = text.replace(old_hash, new_hash, 1)
open(path, "w").write(text)
PY
}

current_version() {
  grep -m1 'version = "' "$1" | sed -E 's/.*version = "([^"]+)".*/\1/'
}

read_hashes() {
  local file="$1"
  OLD_HASHES=()
  while IFS= read -r line; do
    OLD_HASHES+=("$line")
  done < <(grep -oE 'sha256-[A-Za-z0-9+/=]+' "$file")
}

update_single() {
  local name="$1" repo="$2" strip_v="$3" darwin_asset="$4" linux_asset="$5"
  local file="${SCRIPT_DIR}/${name}.nix"
  local tag version cur
  tag="$(latest_tag "$repo")"
  version="$tag"
  if [[ "$strip_v" == "yes" ]]; then version="${tag#v}"; fi
  cur="$(current_version "$file")"
  if [[ "$version" == "$cur" ]]; then
    echo "${name}: up to date (${version})"
    return
  fi
  echo "${name}: ${cur} -> ${version}"
  local base="https://github.com/${repo}/releases/download/${tag}"
  local dh lh
  dh="$(prefetch_hash "${base}/${darwin_asset}")"
  lh="$(prefetch_hash "${base}/${linux_asset}")"
  read_hashes "$file"
  replace_version_and_hashes "$file" "$version" "${OLD_HASHES[0]}" "$dh" "${OLD_HASHES[1]}" "$lh"
}

update_weave() {
  local file="${SCRIPT_DIR}/weave.nix"
  local tag version cur
  tag="$(latest_tag "Ataraxy-Labs/weave")"
  version="${tag#v}"
  cur="$(current_version "$file")"
  if [[ "$version" == "$cur" ]]; then
    echo "weave: up to date (${version})"
    return
  fi
  echo "weave: ${cur} -> ${version}"
  local base="https://github.com/Ataraxy-Labs/weave/releases/download/${tag}"
  local assets=(
    "weave-cli-aarch64-apple-darwin.tar.gz"
    "weave-driver-aarch64-apple-darwin.tar.gz"
    "weave-mcp-aarch64-apple-darwin.tar.gz"
    "weave-cli-x86_64-unknown-linux-gnu.tar.gz"
    "weave-driver-x86_64-unknown-linux-gnu.tar.gz"
    "weave-mcp-x86_64-unknown-linux-gnu.tar.gz"
  )
  read_hashes "$file"
  local args=()
  local i
  for i in "${!assets[@]}"; do
    args+=("${OLD_HASHES[$i]}" "$(prefetch_hash "${base}/${assets[$i]}")")
  done
  replace_version_and_hashes "$file" "$version" "${args[@]}"
}

update_single "agy" "google-antigravity/antigravity-cli" "no" "agy_cli_mac_arm64.tar.gz" "agy_cli_linux_x64.tar.gz"
update_single "pi" "earendil-works/pi" "yes" "pi-darwin-arm64.tar.gz" "pi-linux-x64.tar.gz"
update_single "omnidiff" "ivankovic/omnidiff" "yes" "omnidiff-aarch64-apple-darwin.tar.gz" "omnidiff-x86_64-unknown-linux-musl.tar.gz"
update_weave
update_single "paclear" "orangekame3/paclear" "yes" "paclear_Darwin_arm64.tar.gz" "paclear_Linux_x86_64.tar.gz"
