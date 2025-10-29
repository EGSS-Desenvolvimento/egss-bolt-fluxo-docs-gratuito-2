# 01 — Setup GitHub (Proteção da main)

## Interface (UI)
1. Settings → Code and automation → Branches → Add rule → `main`
2. Ativar:
   - Require PR before merging
   - Required approval (autor ≠ aprovador)
   - Required conversation resolution
3. (Opcional) Restrict who can push → App do Bolt/automação

## CLI
Use `scripts/protect-main.sh`.
