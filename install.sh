#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: ./install.sh [--bin-dir DIR]

Install fkill to a directory on your PATH.

Options:
  --bin-dir DIR  Install location. Default: ~/.local/bin
  -h, --help     Show this help.

Examples:
  ./install.sh
  ./install.sh --bin-dir ~/bin
EOF
}

bin_dir="${HOME}/.local/bin"

while (($# > 0)); do
  case "$1" in
    --bin-dir)
      if (($# < 2)); then
        printf 'install.sh: --bin-dir requires a directory\n' >&2
        exit 2
      fi
      bin_dir=$2
      shift 2
      ;;
    --bin-dir=*)
      bin_dir=${1#*=}
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'install.sh: unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$bin_dir" in
  "~"|"~/"*)
    bin_dir="${HOME}${bin_dir#\~}"
    ;;
esac

script_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source_file="${script_dir}/bin/fkill"
target_file="${bin_dir}/fkill"

if [[ ! -f $source_file ]]; then
  printf 'install.sh: missing source file: %s\n' "$source_file" >&2
  exit 1
fi

install -d "$bin_dir"
install -m 0755 "$source_file" "$target_file"

printf 'Installed fkill to %s\n' "$target_file"

if ! command -v fzf >/dev/null 2>&1; then
  cat >&2 <<'EOF'
Warning: fzf is not installed or is not on PATH.
Install fzf with your package manager before running fkill.
EOF
fi

case ":${PATH}:" in
  *":${bin_dir}:"*) ;;
  *)
    cat >&2 <<EOF
Warning: ${bin_dir} is not on PATH.
Add this to your shell config:
  export PATH="${bin_dir}:\$PATH"
EOF
    ;;
esac
