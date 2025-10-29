#!/usr/bin/env bash
set -euo pipefail

EXPECTED_SUFFIX="-gratuito"
NAME="$(basename "$(git remote get-url origin 2>/dev/null || echo .)")"
NAME="${NAME%.git}"

if [[ "$NAME" != *"$EXPECTED_SUFFIX" ]]; then
  echo "❌ O repositório deve terminar com '$EXPECTED_SUFFIX' (atual: '$NAME')."
  exit 1
fi

echo "✅ Nome do repositório válido: $NAME"
