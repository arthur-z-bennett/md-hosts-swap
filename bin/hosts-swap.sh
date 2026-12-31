#!/usr/bin/env sh
set -eu
CFG="$1"
TARGET="${2:-./hosts.out}"
TMP="$(mktemp "${TARGET}.XXXXXX")"
count=0
while IFS='=' read -r host ip; do
  [ -z "$ip" ] && continue
  printf '%s %s\n' "$(echo "$ip" | tr -d ' "')" "$(echo "$host" | tr -d ' ')" >> "$TMP"
  count=$((count + 1))
done < "$CFG"
mv "$TMP" "$TARGET" && printf '| hosts | %d |\n' "$count"