#!/bin/bash
DIR="$(dirname "$(readlink -f "$0")")"
cd "$DIR" || exit 1
PY="$(find "$DIR" -maxdepth 1 -iname 'launcher.py' | head -1)"
python3 "$PY"
