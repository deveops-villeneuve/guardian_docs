---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_4a75ec_INFRASTRUCTURE_CLEANUP_PLAN"
original_path: "Project_Documentations/05_infrastructure/INFRASTRUCTURE_CLEANUP_PLAN.md"
migration_date: "2026-01-31"
---

# Infrastructure Cleanup Plan

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/INFRASTRUCTURE_CLEANUP_PLAN.md`*

---

# 🏗️ Implementation Plan: Infrastructure Cleanup

> **Plano de Implementação para Limpeza de Infraestrutura**
>
> Data: 2026-01-03 | Status: PENDING APPROVAL

---

## 📋 Sumário Executivo

Este plano detalha a limpeza da infraestrutura do Guardian Agent Enterprise, baseado em:

- ✅ Análise de conteúdo de arquivos (diff)
- ✅ Cruzamento com referências no código
- ✅ Cruzamento com documentação
- ✅ Verificação de arquivos únicos

### Descobertas Chave

| Descoberta | Impacto | Ação |
|------------|---------|------|
| 4 docker-compose **100% idênticos** | Duplicação desnecessária | Remover legacy |
| Scripts usam path `docker/` não `infrastructure/docker/` | Symlink quebrado | Corrigir paths ou criar symlink |
| `aws/` vs `AWS/` são **diretórios diferentes** | Não são duplicados | Consolidar com merge |
| 6 arquivos **únicos** em legacy_transfer | Potencialmente órfãos | Analisar e migrar/remover |

---

## 🎯 Fase 1: Remoção de Duplicados Idênticos

### 1.1 Docker Compose Files (Risco: BAIXO)

**Evidência de Duplicação:**

```
✅ docker-compose.api.yml: IDENTICAL (diff = 0)
✅ docker-compose.mcp.yml: IDENTICAL (diff = 0)
✅ docker-compose.podman.yml: IDENTICAL (diff = 0)
✅ docker-compose.ecs-fargate.yml: IDENTICAL (diff = 0)
```

**Referências no Código:**

| Script | Referência | Path Usado |
|--------|------------|------------|
| `scripts/run_e2e_podman.sh` | docker-compose.ci.yml | `docker/` |
| `scripts/run-with-podman.sh` | docker-compose.podman.yml | `docker/` |

> ⚠️ **IMPORTANTE**: Scripts usam `docker/` não `infrastructure/docker/`

**Ação:**

```bash
# 1. Backup
mkdir -p ~/backup/infrastructure_cleanup_$(date +%Y%m%d)
cp -r infrastructure/podman/legacy_transfer ~/backup/infrastructure_cleanup_$(date +%Y%m%d)/

# 2. Remover duplicados idênticos
rm infrastructure/podman/legacy_transfer/docker-compose.api.yml
rm infrastructure/podman/legacy_transfer/docker-compose.mcp.yml
rm infrastructure/podman/legacy_transfer/docker-compose.podman.yml
rm infrastructure/podman/legacy_transfer/docker-compose.ecs-fargate.yml
```

---

## 🎯 Fase 2: Análise de Arquivos Únicos

### 2.1 Arquivos Únicos em legacy_transfer

| Arquivo | Análise | Decisão |
|---------|---------|---------|
| `docker/` | Subdiretório com more files | Analisar conteúdo |
| `networks/` | Configs de rede | Verificar se usado |
| `playground-1.mongodb.js` | Script de teste MongoDB | **REMOVER** (test artifact) |
| `poetry.lock` | Lock file | **REMOVER** (duplicado da raiz) |
| `pytest_isolated.ini` | Config pytest | **REMOVER** (duplicado) |
| `run_api.py` | Script python | Verificar se usado |

**Ação:**

```bash
# Verificar se são idênticos
diff infrastructure/podman/legacy_transfer/poetry.lock poetry.lock
diff infrastructure/podman/legacy_transfer/pytest_isolated.ini tests/pytest_isolated.ini

# Se idênticos, remover
rm infrastructure/podman/legacy_transfer/poetry.lock
rm infrastructure/podman/legacy_transfer/pytest_isolated.ini
rm infrastructure/podman/legacy_transfer/playground-1.mongodb.js
```

---

## 🎯 Fase 3: Consolidação AWS (Risco: MÉDIO)

### 3.1 Análise das Pastas AWS

**infrastructure/aws/** (lowercase - 22 arquivos):

```
├── AUTOSCALING.md       ← Documentação
├── README.md            ← Documentação
├── environments/        ← Dev/Prod configs
├── modules/             ← Terraform modules (11 subpastas)
├── scripts/             ← Deploy scripts
└── task-definitions/    ← ECS task defs
```

**infrastructure/AWS/** (uppercase - 8 arquivos):

```
├── AWS_CLI/           ← CLI scripts
├── Cloudformation/    ← CFN templates
├── IAM/               ← IAM policies
└── Terraform/         ← Terraform (diferente de modules/)
```

**Conclusão**: São **conteúdos diferentes**, não duplicados!

**Ação Recomendada:**

```bash
# Consolidar mantendo aws/ como padrão (lowercase)
mv infrastructure/AWS/AWS_CLI infrastructure/aws/cli
mv infrastructure/AWS/Cloudformation infrastructure/aws/cloudformation
mv infrastructure/AWS/IAM infrastructure/aws/iam
mv infrastructure/AWS/Terraform/* infrastructure/aws/terraform/ 2>/dev/null || true

# Remover pasta vazia
rm -rf infrastructure/AWS
```

---

## 🎯 Fase 4: Correção de Paths nos Scripts

### 4.1 Scripts com Paths Incorretos

Os scripts referenciam `docker/` mas arquivos estão em `infrastructure/docker/`:

| Script | Path Atual | Path Correto |
|--------|------------|--------------|
| `run_e2e_podman.sh` | `docker/docker-compose.ci.yml` | `infrastructure/docker/docker/` |
| `run-with-podman.sh` | `docker/docker-compose.podman.yml` | `infrastructure/docker/docker/` |

**Opção A: Criar Symlink (Backwards Compatible)**

```bash
# Criar symlink na raiz
ln -s infrastructure/docker/docker docker
```

**Opção B: Atualizar Scripts (Breaking Change)**

```bash
# Atualizar paths nos scripts
sed -i 's|docker/docker-compose|infrastructure/docker/docker/docker-compose|g' scripts/run_e2e_podman.sh
sed -i 's|docker/docker-compose|infrastructure/docker/docker/docker-compose|g' scripts/run-with-podman.sh
```

**Recomendação**: Opção A (symlink) para não quebrar nada.

---

## 🎯 Fase 5: Criar READMEs Faltantes

### 5.1 Script para Criar READMEs

```bash
#!/bin/bash
# create_readmes.sh

dirs=(
  "infrastructure/deployments"
  "infrastructure/docker"
  "infrastructure/examples"
  "infrastructure/helm"
  "infrastructure/jenkins"
  "infrastructure/kubernetes"
  "infrastructure/monitoring"
  "infrastructure/podman"
  "infrastructure/scripts"
  "infrastructure/terraform"
  "infrastructure/volumes"
)

for dir in "${dirs[@]}"; do
  if [ ! -f "${dir}/README.md" ]; then
    name=$(basename "$dir")
    cat > "${dir}/README.md" << EOF
# ${name^} Infrastructure

> Auto-generated documentation placeholder

## Overview

This directory contains ${name} configuration files for Guardian Agent Enterprise.

## Contents

$(ls -1 "$dir" | head -10 | sed 's/^/- /')

---

*TODO: Add detailed documentation*
EOF
    echo "Created: ${dir}/README.md"
  fi
done
```

---

## 📊 Resumo de Impacto

| Fase | Ação | Arquivos Afetados | Risco |
|------|------|-------------------|-------|
| **1** | Remover docker-compose duplicados | 4 | 🟢 Baixo |
| **2** | Remover arquivos órfãos | 5 | 🟢 Baixo |
| **3** | Consolidar AWS | 8 | 🟡 Médio |
| **4** | Criar symlink docker/ | 1 | 🟢 Baixo |
| **5** | Criar READMEs | 11 | 🟢 Zero |

---

## ✅ Checklist de Execução

### Pré-Execução

- [ ] Criar branch `cleanup/infrastructure-consolidation`
- [ ] Backup completo de `infrastructure/`
- [ ] Verificar que CI não está rodando

### Fase 1 - Duplicados Docker

- [ ] Verificar diff dos 4 arquivos (confirmado: idênticos)
- [ ] Remover duplicados de legacy_transfer
- [ ] Commit: `chore: remove duplicate docker-compose files`

### Fase 2 - Órfãos

- [ ] Remover `playground-1.mongodb.js`
- [ ] Remover `poetry.lock` (verificar se idêntico)
- [ ] Remover `pytest_isolated.ini`
- [ ] Analisar `run_api.py`
- [ ] Commit: `chore: remove orphan files from legacy_transfer`

### Fase 3 - Consolidar AWS

- [ ] Mover AWS/AWS_CLI → aws/cli
- [ ] Mover AWS/Cloudformation → aws/cloudformation
- [ ] Mover AWS/IAM → aws/iam
- [ ] Merge Terraform
- [ ] Remover pasta AWS/
- [ ] Commit: `refactor: consolidate AWS infrastructure to lowercase`

### Fase 4 - Symlink

- [ ] Criar symlink `docker` → `infrastructure/docker/docker`
- [ ] Testar scripts afetados
- [ ] Commit: `fix: create docker symlink for backward compatibility`

### Fase 5 - READMEs

- [ ] Executar script create_readmes.sh
- [ ] Commit: `docs: add README placeholders for infrastructure dirs`

### Pós-Execução

- [ ] Rodar testes de integração
- [ ] Verificar CI pipeline
- [ ] Merge para main
- [ ] Atualizar INFRASTRUCTURE_INVENTORY.md

---

## 🔗 Referências Cruzadas

| Documento | Localização | Status |
|-----------|-------------|--------|
| INFRASTRUCTURE_INVENTORY.md | Raiz | ✅ Criado |
| INFRASTRUCTURE_ANALYSIS.md | 03_infrastructure/ | ✅ Criado |
| Release FFM docs | 01_FFM/ | ⚠️ Menciona paths antigos |

---

## ⚠️ Riscos e Mitigações

| Risco | Probabilidade | Mitigação |
|-------|---------------|-----------|
| Scripts quebram após remoção | Baixa | Symlink mantém compatibilidade |
| CI pipeline falha | Média | Testar em branch antes de merge |
| Perda de arquivo importante | Baixa | Backup completo antes |

---

> **Aprovação Necessária**: Este plano requer aprovação do usuário antes da execução.
