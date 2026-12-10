#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: tools/decompile-apk.sh [all|jadx|apktool] [--input APK] [--out DIR]

Decompile an APK statically with locally installed tools. The default input is
lxt.apk at the repository root; the default output directory is
build/decompiled.

Modes:
  all      Run JADX and Apktool (default)
  jadx     Decompile code/resources with JADX
  apktool  Decode the manifest and resources with Apktool

Options:
  --input APK  APK file to process
  --out DIR    Output directory
  -h, --help   Show this help
EOF
}

mode="all"
if [[ $# -gt 0 && "$1" != --* && "$1" != -h ]]; then
  mode="$1"
  shift
fi

input="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/lxt.apk"
output="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/build/decompiled"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input)
      [[ $# -ge 2 ]] || { echo "Missing value for --input" >&2; exit 2; }
      input="$2"
      shift 2
      ;;
    --out)
      [[ $# -ge 2 ]] || { echo "Missing value for --out" >&2; exit 2; }
      output="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$mode" in
  all|jadx|apktool) ;;
  *) echo "Unknown mode: $mode" >&2; usage >&2; exit 2 ;;
esac

if [[ ! -f "$input" ]]; then
  echo "APK not found: $input" >&2
  exit 1
fi

if [[ "$mode" == all || "$mode" == jadx ]]; then
  command -v jadx >/dev/null 2>&1 || {
    echo "JADX is required for mode '$mode' but was not found on PATH." >&2
    echo "Install JADX from https://github.com/skylot/jadx, then retry." >&2
    exit 1
  }
fi
if [[ "$mode" == all || "$mode" == apktool ]]; then
  command -v apktool >/dev/null 2>&1 || {
    echo "Apktool is required for mode '$mode' but was not found on PATH." >&2
    echo "Install Apktool from https://github.com/iBotPeaches/Apktool, then retry." >&2
    exit 1
  }
fi

mkdir -p "$output"
if [[ "$mode" == all || "$mode" == jadx ]]; then
  jadx -d "$output/jadx" "$input"
fi
if [[ "$mode" == all || "$mode" == apktool ]]; then
  apktool d -f -o "$output/apktool" "$input"
fi

echo "Decompilation output: $output"
