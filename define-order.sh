#!/usr/bin/env bash
set -euo pipefail
cd $(dirname $0)

source ./common.sh

[ -f "$list_txt" ] || {
  echo Aborting: file \"$list_txt\" does not exists!
  exit 1
}

echo \$list_txt is \"$list_txt\".
echo Defining the order for the files as configured in \$list_txt...

base_epoch=$(date +%s)
offset=0

while IFS= read -r f; do
  [[ -z "$f" || "$f" =~ ^# ]] && continue
  if [[ -e "$f" ]]; then
    ts=$((base_epoch - offset))
    touch -m -d "@$ts" -- "$f"
    offset=$((offset + 1))
  else
    printf '⚠️ WARN: file not found: %s\n' "$f" >&2
  fi
done <"$list_txt"
