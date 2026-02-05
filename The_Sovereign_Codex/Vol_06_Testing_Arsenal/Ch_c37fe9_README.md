---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_c37fe9_README"
original_path: "tests/mocks/prism/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `tests/mocks/prism/README.md`*

---

# Prism Mock Server

Este diretório contém a configuração executável do Prism para testes.

## Arquivos

| Arquivo | Descrição |
|---------|-----------|
| `start-prism.sh` | Script para iniciar o mock server |
| `prism.config.json` | Configuração opcional |

## Uso

```bash
# Modo padrão (porta 4010)
./start-prism.sh

# Porta customizada
./start-prism.sh 8080

# Modo chaos (erros aleatórios)
./start-prism.sh 4010 chaos

# Modo lento (simula latência)
./start-prism.sh 4010 slow
```

## Pré-requisitos

```bash
npm install -g @stoplight/prism-cli
```

## Documentação

Veja [02_testing/Mocks/README.md](../../../Project_Documentations/02_testing/Mocks/README.md)
