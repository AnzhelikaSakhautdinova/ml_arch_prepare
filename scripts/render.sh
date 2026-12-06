#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for source in diagrams/*.mmd; do
  for format in svg png; do
    mmdc -i "$source" -o "${source%.mmd}.$format" \
      -c mermaid-config.json -b white -w 2200 -H 2200 -s 1.5 "$@"
  done
done
