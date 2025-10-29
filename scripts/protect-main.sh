#!/usr/bin/env bash
set -euo pipefail

ORG="${1:?org}"
REPO="${2:?repo}"
SLUG="${3:-}" # opcional: App/usuário com push permitido

# Proteção básica da main
gh api -X PUT   repos/$ORG/$REPO/branches/main/protection   -H "Accept: application/vnd.github+json"   -f required_pull_request_reviews.dismiss_stale_reviews=true   -f required_pull_request_reviews.required_approving_review_count=1   -f enforce_admins=true   -f required_conversation_resolution=true   -f restrictions=

# Restringir push para App (quando disponível)
if [[ -n "$SLUG" ]]; then
  gh api -X PUT     repos/$ORG/$REPO/branches/main/protection/restrictions/apps     -H "Accept: application/vnd.github+json"     -f "apps[]=$SLUG" || { echo "Aviso: 'Restrict who can push' não aplicado (plano/permissão)."; }
fi

echo "✔ Proteção aplicada em $ORG/$REPO (main)."
