#!/usr/bin/env bash
set -euo pipefail

if [[ $(rustc -vV | sed -n 's/^host: //p') != x86_64-unknown-linux-gnu ]]; then
  echo 'This trial requires Linux x86_64 GNU. Use pnpm cargo instead.' >&2
  exit 1
fi

case ${1:-} in
  build) args=(build --locked) ;;
  test) args=(test --locked --verify-reuse) ;;
  *) echo 'Usage: pnpm sr:trial build|test [options]' >&2; exit 2 ;;
esac
shift

version=0.2.0
revision=02146cb950750e4c58e775708b0b5304ec02d020
installer_sha=1af52f007c80b77625e330ce24010228ae36e787e2f547617ae380e92b0e62a1
binary_sha=78e471431cebca205e9859a060abb17d19b569cc66fd13cc0c373ac765d255de
bin="$PWD/node_modules/.cache/don-subrosa/$version"
if [[ ! -e $bin/sr ]]; then
  mkdir -p "$bin"
  installer=$(mktemp "$bin/install.XXXXXXXX")
  trap 'rm -f "$installer"' EXIT
  curl -fsSL --proto '=https' --proto-redir '=https' --max-time 120 \
    "https://github.com/rebasedinc/subrosa/releases/download/subrosa-v$version/install.sh" -o "$installer"
  printf '%s  %s\n' "$installer_sha" "$installer" | sha256sum --check --status
  # The official installer verifies the archive's SSH signature before extraction.
  SUBROSA_RELEASES=https://github.com/rebasedinc/subrosa/releases SUBROSA_INSTALL="$bin" \
    sh "$installer" "$version" "$revision"
  rm -f "$installer"
  trap - EXIT
fi
printf '%s  %s\n' "$binary_sha" "$bin/sr" | sha256sum --check --quiet
cd src-tauri
exec "$bin/sr" "${args[@]}" "$@"
