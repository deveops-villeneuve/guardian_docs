---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_a6a4a6_INFRASTRUCTURE_ANALYSIS"
original_path: "Project_Documentations/05_infrastructure/INFRASTRUCTURE_ANALYSIS.md"
migration_date: "2026-01-31"
---

# Infrastructure Analysis

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/INFRASTRUCTURE_ANALYSIS.md`*

---

# 🔍 Infrastructure Analysis Report

> **Análise de Gaps, Duplicados e Órfãos**
>
> Generated: 2026-01-03

---

## 📊 Executive Summary

| Categoria | Count | Status |
|-----------|-------|--------|
| **Diretórios sem README** | 12 | ⚠️ Gap |
| **Docker Compose duplicados** | 6 | 🔴 Duplicado |
| **Legacy files** | 10+ | 🟡 Candidatos a remoção |
| **AWS folders duplicados** | 2 (`aws/` vs `AWS/`) | 🔴 Conflito |
| **Monitoring duplicado** | 2 (`monitoring/` vs `Monitoring/`) | 🔴 Conflito |

---

## 🔴 DUPLICADOS CRÍTICOS

### 1. Case-Sensitivity Conflicts

```
infrastructure/
├── aws/          ← lowercase (22 arquivos)
├── AWS/          ← UPPERCASE (8 arquivos) ⚠️ CONFLITO
├── monitoring/   ← lowercase (2 arquivos)
└── Monitoring/   ← Mixed case ⚠️ CONFLITO
```

**Recomendação**: Consolidar em lowercase e remover duplicatas.

### 2. Docker Compose Duplicados

| Arquivo | Localização 1 | Localização 2 |
|---------|---------------|---------------|
| `docker-compose.api.yml` | `docker/docker/` | `podman/legacy_transfer/` |
| `docker-compose.mcp.yml` | `docker/docker/` | `podman/legacy_transfer/` |
| `docker-compose.ecs-fargate.yml` | `docker/docker/` | `podman/legacy_transfer/` |
| `docker-compose.podman.yml` | `docker/docker/` | `podman/legacy_transfer/` |

**Recomendação**: Remover `podman/legacy_transfer/` após verificar que não está em uso.

### 3. Kubernetes Duplicados

| Arquivo | Localização |
|---------|-------------|
| `configmap.yaml` | Múltiplas pastas |
| `secrets.yaml` | Múltiplas pastas |

---

## ⚠️ GAPS - Diretórios sem Documentação

Os seguintes diretórios não possuem `README.md` ou `INDEX.md`:

| Diretório | Conteúdo | Prioridade |
|-----------|----------|------------|
| `infrastructure/AWS/` | CloudFormation, Terraform | 🔴 Alta |
| `infrastructure/deployments/` | Deploy configs | 🔴 Alta |
| `infrastructure/docker/` | Dockerfiles, Compose | 🔴 Alta |
| `infrastructure/kubernetes/` | K8s manifests | 🔴 Alta |
| `infrastructure/helm/` | Helm charts | 🟡 Média |
| `infrastructure/jenkins/` | CI/CD configs | 🟡 Média |
| `infrastructure/terraform/` | Terraform modules | 🟡 Média |
| `infrastructure/examples/` | Exemplos | 🟢 Baixa |
| `infrastructure/monitoring/` | Monitoring configs | 🟢 Baixa |
| `infrastructure/scripts/` | Utility scripts | 🟢 Baixa |
| `infrastructure/volumes/` | Volume mounts | 🟢 Baixa |

---

## 🟡 ÓRFÃOS - Candidatos a Remoção

### 1. Legacy Transfer Folder

```
infrastructure/podman/legacy_transfer/
├── docker/                      ← Duplicado de docker/docker/
├── docker-compose.api.yml       ← Duplicado
├── docker-compose.ecs-fargate.yml ← Duplicado
├── docker-compose.mcp.yml       ← Duplicado
├── docker-compose.podman.yml    ← Duplicado
├── networks/                    ← Pode ser órfão
├── playground-1.mongodb.js      ← Arquivo de teste?
├── poetry.lock                  ← Órfão (deveria estar na raiz)
├── pytest_isolated.ini          ← Órfão
└── run_api.py                   ← Órfão
```

**Recomendação**: Backup e remoção após validação.

### 2. Arquivos Potencialmente Órfãos

| Arquivo | Localização | Razão |
|---------|-------------|-------|
| `playground-1.mongodb.js` | legacy_transfer | Parece temporário |
| `poetry.lock` | legacy_transfer | Deveria estar na raiz |
| `pytest_isolated.ini` | legacy_transfer | Config duplicada |

---

## 📁 Estrutura Atual vs Recomendada

### Atual (Problemas)

```
infrastructure/
├── aws/              ← lowercase
├── AWS/              ← UPPERCASE (conflito!)
├── docker/
│   ├── compose/      ← 1 arquivo
│   ├── docker/       ← Nome confuso (docker/docker/)
│   └── dockerfiles/
├── kubernetes/
├── monitoring/       ← lowercase
├── Monitoring/       ← Mixed case (conflito!)
├── podman/
│   └── legacy_transfer/  ← Órfãos
└── terraform/
```

### Recomendada (Limpa)

```
infrastructure/
├── README.md           ← CRIAR
├── aws/
│   ├── README.md       ← CRIAR
│   ├── cloudformation/
│   ├── terraform/
│   └── modules/
├── docker/
│   ├── README.md       ← CRIAR
│   ├── compose/
│   └── dockerfiles/
├── kubernetes/
│   ├── README.md       ← CRIAR
│   └── manifests/
├── helm/
│   └── README.md       ← CRIAR
├── jenkins/
│   └── README.md       ← CRIAR
├── monitoring/
│   └── README.md       ← CRIAR
├── podman/
│   └── README.md       ← CRIAR
└── terraform/
    └── README.md       ← CRIAR
```

---

## 🛠️ Ações Recomendadas

### Fase 1: Remover Duplicados (Risco Baixo)

```bash
# 1. Backup
cp -r infrastructure/podman/legacy_transfer ~/backup_legacy_transfer

# 2. Remover legacy após validação
rm -rf infrastructure/podman/legacy_transfer

# 3. Consolidar AWS (mover uppercase para lowercase)
mv infrastructure/AWS/* infrastructure/aws/
rm -rf infrastructure/AWS

# 4. Consolidar Monitoring
mv infrastructure/Monitoring/* infrastructure/monitoring/
rm -rf infrastructure/Monitoring
```

### Fase 2: Criar READMEs (Risco Zero)

```bash
# Script para criar READMEs básicos
for dir in infrastructure/*/; do
  if [ ! -f "${dir}README.md" ]; then
    name=$(basename "$dir")
    echo "# ${name^} Infrastructure" > "${dir}README.md"
    echo "" >> "${dir}README.md"
    echo "> Auto-generated placeholder" >> "${dir}README.md"
  fi
done
```

### Fase 3: Reorganizar (Risco Médio)

- Mover `docker/docker/` para `docker/compose/`
- Renomear arquivos para padrão consistente

---

## 📈 Métricas Atuais

| Métrica | Valor |
|---------|-------|
| **Total de diretórios** | 15 |
| **Diretórios sem README** | 12 (80%) |
| **Arquivos duplicados** | 6+ |
| **Legacy files** | 10+ |
| **Conflitos de case** | 2 |

---

## ✅ Checklist de Limpeza

- [ ] Backup de `legacy_transfer/`
- [ ] Remover `infrastructure/AWS/` (consolidar em `aws/`)
- [ ] Remover `infrastructure/Monitoring/` (consolidar em `monitoring/`)
- [ ] Remover `podman/legacy_transfer/`
- [ ] Criar READMEs para cada subdiretório
- [ ] Reorganizar estrutura de `docker/`
- [ ] Atualizar referências em scripts

---

> *Relatório gerado automaticamente. Validar antes de executar ações.*
