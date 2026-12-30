#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repository_root="$(cd -- "$script_dir/.." && pwd)"
diagnostics=false
if [[ ${1-} == diagnostics ]]; then
  diagnostics=true
  shift
fi
if (( $# > 1 )) || [[ ${1-} == -* ]] ||
   [[ $# == 1 && $diagnostics == false && $1 != */* && $1 != . && $1 != .. ]]; then
  echo "Usage: build-op.sh [diagnostics] [output path]. Prefix a relative folder with ./" >&2
  exit 1
fi
output_directory="${1:-$repository_root/dist}"

if [[ ! -d "$repository_root/src" ]]; then
  echo "Error: Could not find $repository_root/src" >&2
  exit 1
fi
if ! command -v zip >/dev/null 2>&1; then
  echo "Error: zip is required to package the plugin" >&2
  exit 1
fi

if [[ $diagnostics == true ]]; then
  exec node "$repository_root/dev/build.mjs" --output-directory "$output_directory"
fi

mkdir -p "$output_directory"
output_directory="$(cd -- "$output_directory" && pwd)"
manifest="$repository_root/info.toml"
if [[ ! -f "$manifest" ]]; then
  echo "Error: Could not find $manifest" >&2
  exit 1
fi

artifact="$output_directory/tm-webhooks.op"
rm -f -- "$artifact"
(
  cd -- "$repository_root"
  zip -rq "$artifact" info.toml src
)
printf 'Created %s\n' "$artifact"
