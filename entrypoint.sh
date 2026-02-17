#!/bin/sh
set -eu

words="${1:-3}"

case "$words" in
  ''|*[!0-9]*)
    echo "word count must be a positive integer" >&2
    exit 2
    ;;
esac

if [ "$words" -lt 1 ]; then
  echo "word count must be >= 1" >&2
  exit 2
fi

# mnencode produces ceil(bytes * 11 / 16) words.
bytes=$(( (words * 16 + 10) / 11 ))

head -c "$bytes" /dev/urandom \
  | /opt/bin/mnencode 2>/dev/null \
  | tr '\n.' '  ' \
  | awk -v limit="$words" '{
      for (i = 1; i <= NF && i <= limit; i++) {
        printf "%s%s", $i, (i < limit ? "." : "\n")
      }
    }'
