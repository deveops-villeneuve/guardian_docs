---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_65adc2_README"
original_path: "Project_Documentations/14_Genesis/Bash_Scripts/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Bash_Scripts/README.md`*

---

# 🔺 Genesis Bash Scripts

> Scripts de automação para setup completo do Guardian Agent Enterprise

## Visão Geral

O **Genesis** é um conjunto de scripts Bash que automatizam a criação e configuração de todo o ambiente Guardian Agent.

## Estrutura

```
Genesis_Bash_Scripts/
├── genesis.sh                    # 🎯 Master Script
├── README.md                     # Este arquivo
├── Genesis_Pastas_Arquivos/      # 1️⃣ Estrutura
│   └── setup_pastas_arquivos.sh
├── Genesis_Infrastructure/       # 2️⃣ Infraestrutura
│   └── setup_infrastructure.sh
├── Genesis_Data_Bases/           # 3️⃣ Bancos de Dados
│   └── setup_databases.sh
├── Genesis_src/                  # 4️⃣ Código Fonte
│   └── setup_src.sh
├── Genesis_Cursorrules/          # 5️⃣ IDE Config
│   └── setup_cursorrules.sh
└── Genesis_Piramide_Tests/       # 6️⃣ Testes
    └── setup_piramide_tests.sh
```

## Uso Rápido

```bash
# Setup completo (recomendado para novo ambiente)
./genesis.sh --full

# Setup mínimo (apenas verificação)
./genesis.sh
```

## Scripts Individuais

### 1. Pastas e Arquivos
```bash
./Genesis_Pastas_Arquivos/setup_pastas_arquivos.sh [--full]
```
Cria toda a estrutura de diretórios: `src/`, `tests/`, `Project_Documentations/`

### 2. Infrastructure
```bash
./Genesis_Infrastructure/setup_infrastructure.sh [--localstack] [--podman]
```
- Configura LocalStack para Demo Tier
- Verifica Podman/Docker
- Cria `.env.template`

### 3. Data Bases
```bash
./Genesis_Data_Bases/setup_databases.sh [--seed] [--demo]
```
- Cria índices MongoDB
- Verifica conexões Redis
- Seed de dados (opcional)

### 4. Source Code
```bash
./Genesis_src/setup_src.sh [--install-deps]
```
- Verifica estrutura `src/`
- Instala dependências Python/Go
- Valida builds

### 5. Cursorrules
```bash
./Genesis_Cursorrules/setup_cursorrules.sh
```
- Configura `.cursorrules`
- Cria workflows padrão

### 6. Pirâmide de Testes
```bash
./Genesis_Piramide_Tests/setup_piramide_tests.sh [--run-unit] [--run-all]
```
- Verifica estrutura de testes
- Exibe estatísticas
- Executa testes (opcional)

## Ordem de Execução

```mermaid
graph TD
    A[genesis.sh] --> B[1. Pastas e Arquivos]
    B --> C[2. Infrastructure]
    C --> D[3. Data Bases]
    D --> E[4. Source Code]
    E --> F[5. Cursorrules]
    F --> G[6. Pirâmide de Testes]
    G --> H[✅ Setup Completo]
```

## Variáveis de Ambiente

| Variável | Padrão | Descrição |
|----------|--------|-----------|
| `BASE_DIR` | Auto-detect | Raiz do projeto |
| `MONGO_HOST` | 192.168.1.48 | Host MongoDB |
| `REDIS_HOST` | 192.168.1.48 | Host Redis |

## Requisitos

- Bash 4.0+
- Python 3.10+
- Go 1.21+
- Docker/Podman (opcional)
- MongoDB, Redis (para setup_databases)

---

*Última atualização: 2025-12-27*
