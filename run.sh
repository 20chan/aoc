#!/bin/bash

# usage: run.sh [language] [path]
# example: run.sh goose 2026/2/2-0.goose
# languages: goose, python, typescript, csharp, bash
# zsh completion: source <(./run.sh completion)

set -e

if [ "$1" == completion ]; then
  cat <<'EOF'
#compdef run.sh
_run.sh() {
  local -A ext=(goose goose python py typescript ts csharp cs bash sh)
  case $CURRENT in
    2) compadd -- ${(k)ext} ;;
    3) [[ -n ${ext[$words[2]]} ]] && compadd -- <->/<->/*.${ext[$words[2]]}(N) ;;
  esac
}
compdef _run.sh run.sh
EOF
  exit
fi

if [ "$#" != 2 ]; then
  sed -n '3,6p' "$0"
  exit 1
fi

# solutions read ./input relative to their own directory
cd "$(dirname "$2")"
file=$(basename "$2")

case $1 in
  goose) goose run "$file" ;;
  python) python3 "$file" ;;
  typescript) npx tsx "$file" ;;
  csharp) dotnet run "$file" ;;
  bash) bash "$file" ;;
  *) echo "unknown language: $1" >&2; exit 1 ;;
esac
