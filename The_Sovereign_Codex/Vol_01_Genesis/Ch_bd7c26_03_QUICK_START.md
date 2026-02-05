---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_bd7c26_03_QUICK_START"
original_path: "Project_Documentations/00_ROOT/03_QUICK_START.md"
migration_date: "2026-01-31"
---

# 03 Quick Start

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/03_QUICK_START.md`*

---

# 🚀 Quick Start Guide

> **Objetivo:** Rodar o Guardian Agent em menos de 5 minutos.

---

## Pré-requisitos

```bash
# Verificar versões
python --version   # Python 3.11+
go version         # Go 1.21+
poetry --version   # Poetry 1.7+
```

---

## 1️⃣ Clone & Install (2 min)

```bash
# Clone
git clone https://github.com/deveops-villeneuve/guardian_agent_enterprise.git
cd guardian_agent_enterprise

# Install Python dependencies
poetry install

# Install Go CLI
cd src/guardian_cli_go
go build -o guardian-cli ./cmd/guardian-cli
cd ../..
```

---

## 2️⃣ Run Tests (1 min)

```bash
# Unit tests (rápido)
poetry run pytest tests/unit/ -q --tb=no

# Verificar saúde
poetry run pytest tests/unit/ -q | tail -5
# Esperado: "1170+ passed"
```

---

## 3️⃣ First Scan - Demo Mode (1 min)

```bash
# Com Go CLI (Demo/Mock)
./src/guardian_cli_go/guardian-cli scan --demo

# Ou com Python
poetry run python -m guardian_agent.main --demo
```

---

## 4️⃣ Start API Server (opcional)

```bash
# Terminal 1: MongoDB + Redis (se não tiver rodando)
podman-compose -f podman/docker-compose.dev.yml up -d

# Terminal 2: API
poetry run python run_api.py

# Acesse: http://localhost:8000/docs
```

---

## 🎯 Próximos Passos

| Ação | Comando/Link |
|------|--------------|
| Entender arquitetura | Leia `PROJECT_STRUCTURE.md` |
| Rodar scan real AWS | Configure `~/.aws/credentials` e use `--profile` |
| Contribuir código | Leia `CONTRIBUTION_GUIDE.md` |
| Entender termos | Consulte `GLOSSARY.md` |

---

## 🆘 Troubleshooting

### Erro: "Module not found"

```bash
poetry install --sync
```

### Erro: "MongoDB connection refused"

```bash
podman-compose -f podman/docker-compose.dev.yml up -d mongo redis
```

### Erro: "Go build failed"

```bash
cd src/guardian_cli_go && go mod tidy && go build ./...
```

---

*Atualizado em 2026-01-02*
