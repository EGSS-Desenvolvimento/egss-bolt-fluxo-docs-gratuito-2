# 🚀 EGSS — Bolt Fluxo Gratuito SVC

**Versão:** 1.0.0 • **Data:** 27/10/2025  
**Organização:** EG Smart Solutions • **Equipe:** EGSS Desenvolvimento

---

## 🎯 Objetivo

Este repositório entrega a **primeira versão** (v1.0.0) do fluxo gratuito EGSS, cobrindo do **primeiro prompt no Bolt.new** até o **deploy final na Vercel**, com governança mínima, automação e padronização.

> 💡 Este ciclo explica o funcionamento técnico e organizacional completo do **Fluxo Gratuito EGSS** — do prompt inicial até a publicação em produção.

---

## 🧩 Estrutura do repositório

| Pasta | Função |
|-------|--------|
| `/prompts` | Prompts oficiais para o Bolt.new (01 → 05) |
| `/docs` | Guias técnicos e passo a passo (00 → 05) |
| `/scripts` | Automação local/CI para governança |
| `/.github` | CI, templates e CODEOWNERS |
| `.env.example` | Modelo de env (Supabase / Vercel) |

---

## ⚡ Papel do Bolt.new (o que cada prompt faz)

| Prompt | Quando usar | O que o Bolt faz |
|--------|--------------|------------------|
| `01-criacao-inicial.md` | 1º passo | Cria repo GitHub com nome padrão, estrutura base, branch `main` e arquivos iniciais. |
| `02-supabase-gratuito.md` | 2º passo | Conecta **Supabase (gratuito)**: gera `.env`, integra client e prepara backend. |
| `03-vercel-hobby.md` | 3º passo | Conecta à **Vercel (Hobby)**: define `main` como produção e variáveis de ambiente. |
| `04-governanca-github.md` | 4º passo | Aplica **governança**: PR obrigatória, autor ≠ aprovador, CI obrigatório; se disponível, **Restrict who can push**. |
| `05-publicacao.md` | 5º passo | Executa checklist final, dispara build/deploy e registra status de publicação. |

> Execute na sequência 01 → 05. Cada prompt pressupõe o estado do anterior.

---

## 🔁 Ciclo completo (passo a passo)

### 1) Criação (Bolt.new)
- Cole `prompts/01-criacao-inicial.md`
- Padrão de nome: `{produto}-{componente}[-{tipo}]-gratuito` (ex.: `portal-cliente-frontend-gratuito`)
- Branch padrão: `main`

### 2) Proteção da `main`
- UI: Settings → Branches → Add rule → `main`
  - Require PR, autor ≠ aprovador, conversation resolution
  - (Opcional) Restrict who can push: App do Bolt/automação
- CLI: `bash scripts/protect-main.sh EGSS-Desenvolvimento nome-do-repo`

### 3) Supabase (gratuito)
- Crie projeto no Supabase, copie **Project URL** e **Anon Key**
- Preencha `.env` conforme `.env.example`
- Rode `prompts/02-supabase-gratuito.md` para gerar integrações

### 4) Vercel (Hobby)
- Importe o repositório na Vercel
- Production Branch = `main`
- Adicione `SUPABASE_URL` e `SUPABASE_ANON_KEY`
- (Opcional) use `prompts/03-vercel-hobby.md` para automatizar

### 5) Governança e CI
- Execute `prompts/04-governanca-github.md`
- CI fica em `.github/workflows/ci.yml`
- Owners: `.github/CODEOWNERS`
- Templates: PR/Issue

### 6) Publicação e validação
- Checklist: `docs/05-checklist-go-live.md`
- Merge da PR → CI → deploy automático Vercel
- Execute `prompts/05-publicacao.md` para registrar a entrega

---

## 🧰 Scripts

| Script | Descrição |
|--------|-----------|
| `scripts/protect-main.sh` | Protege a `main` via API do GitHub |
| `scripts/check-repo-naming.sh` | Verifica sufixo `-gratuito` |
| `scripts/print-next-steps.sh` | Imprime próximos passos no CI |

Execute localmente:
```bash
bash scripts/check-repo-naming.sh
```

---

## ⚙️ CI/CD

Workflow: `.github/workflows/ci.yml`  
- Valida nome do repo  
- Lint Markdown  
- Mostra próximos passos  
O **merge em `main`** aciona deploy na Vercel.

---

## 🔗 Integrações e referências (EGSS)

- Padrões: egss-git-naming-standards-docs
- Kit de automação: egss-automation-kit-gratuito
- Inicializador Bolt: egss-bolt-github-initializer-svc-gratuito

---

## 🧾 Versão

- `CHANGELOG.md` registra mudanças (esta é a **v1.0.0 inicial**).
