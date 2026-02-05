---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_f03d8e_DATAOPS_MIGRATIONS"
original_path: "Project_Documentations/04_Architecture/02_data/DATAOPS_MIGRATIONS.md"
migration_date: "2026-01-31"
---

# Dataops Migrations

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/02_data/DATAOPS_MIGRATIONS.md`*

---

# 🗃️ DataOps - Database as Code

> **Estratégia de Migrations e Versionamento de Banco de Dados**

O Guardian Agent trata o banco de dados com o mesmo rigor que o código-fonte, usando **Database as Code** para garantir rastreabilidade e retrocompatibilidade.

---

## 🎯 Princípio: Database as Code

```
Code Version → Database Version
      ↓              ↓
   v4.0.6    =   migration_015
```

Toda mudança de schema é:

- ✅ Versionada no Git
- ✅ Testável em CI
- ✅ Rollback automático
- ✅ Auditável

---

## 🔄 Pipeline de Migrations

```
┌─────────────────────────────────────────────────────────────┐
│                  PIPELINE DATAOPS                            │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  1. TERRAFORM      2. MIGRATIONS    3. APP DEPLOY           │
│  ─────────────     ─────────────    ─────────────           │
│  Create RDS/Mongo  Run pending      Deploy app v2           │
│  Network config    schema changes   that uses new schema    │
│  Output endpoint   Verify success                           │
│                          │                                   │
│                          ▼                                   │
│               ┌─────────────────────┐                       │
│               │ ROLLBACK AVAILABLE  │                       │
│               └─────────────────────┘                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 📂 Estrutura de Migrations

```
migrations/
├── mongodb/
│   ├── 001_initial_schema.js
│   ├── 002_add_findings_collection.js
│   ├── 003_add_compliance_indexes.js
│   └── 004_add_user_preferences.js
├── flyway/
│   ├── V001__initial_schema.sql
│   ├── V002__add_audit_tables.sql
│   └── V003__add_billing_tables.sql
└── seeds/
    ├── demo_data.json
    └── test_fixtures.json
```

---

## 🎯 Regra de Ouro: Ordem de Execução

| Ordem | Componente | Ação |
|-------|------------|------|
| 1️⃣ | **Terraform** | Cria servidor de banco |
| 2️⃣ | **Migrations** | Atualiza schema |
| 3️⃣ | **Seeds** | Insere dados iniciais |
| 4️⃣ | **Application** | Deploy do código |

**Nunca invert this order!**

---

## 🔧 Ferramentas

| Banco | Ferramenta | Arquivo |
|-------|------------|---------|
| MongoDB | `mongomigrate` / Scripts | `migrations/mongodb/` |
| PostgreSQL | Flyway | `migrations/flyway/` |
| Redis | N/A | Sem schema |

---

## 🔄 Expand and Contract (Zero Downtime)

Para mudanças de schema **sem downtime**, seguimos o padrão Expand and Contract:

### Exemplo: Renomear `user_name` → `full_name`

| Deploy | Ação | Estado |
|--------|------|--------|
| **1. Expand** | Cria coluna `full_name` | Ambas existem |
| **2. Migrate** | Copia dados | Dados duplicados |
| **3. Code v2** | App usa `full_name` | Leitura migrada |
| **4. Contract** | Remove `user_name` | Limpeza |

```
Deploy 1:  [user_name] + [full_name (new)]
Deploy 2:  [user_name] → [full_name (copy)]
Deploy 3:  App reads [full_name only]
Deploy 4:  [full_name only]
```

---

## 📋 Exemplo de Migration (MongoDB)

```javascript
// migrations/mongodb/005_add_cost_tracking.js
module.exports = {
  up: async (db) => {
    // Expand: adiciona campo
    await db.collection('scans').updateMany(
      {},
      { $set: { estimated_cost: 0.0 } }
    );

    // Adiciona índice
    await db.collection('scans').createIndex({ estimated_cost: 1 });
  },

  down: async (db) => {
    // Rollback: remove campo
    await db.collection('scans').updateMany(
      {},
      { $unset: { estimated_cost: "" } }
    );
  }
};
```

---

## 🔒 Secrets Management

```yaml
# Exemplo de pipeline
stages:
  - infra-apply
  - db-migration
  - app-deploy

infra-apply:
  script:
    - terraform apply
    - terraform output -raw db_endpoint > /tmp/db_host.txt
    # Salva credenciais no Vault
    - vault kv put secret/guardian/db password=$DB_PASS

db-migration:
  script:
    # Lê credenciais do Vault
    - export DB_PASS=$(vault kv get -field=password secret/guardian/db)
    - export DB_HOST=$(cat /tmp/db_host.txt)
    - mongo-migrate --host=$DB_HOST --password=$DB_PASS migrate
```

---

## 📊 Métricas DataOps

| Métrica | Descrição | Target |
|---------|-----------|--------|
| **Migration Success Rate** | % migrations sem erro | 100% |
| **Rollback Time** | Tempo para reverter | < 5 min |
| **Schema Drift** | Desvio do estado desejado | 0 |

---

## 🔗 Referências

- `ALM_DEVSECOPS_STRATEGY.md` - Estratégia geral
- `MONGODB_SCHEMAS.md` - Schemas atuais
- `WORKFLOW_CI_CD.md` - Pipeline

---

*Atualizado: 2026-01-02 | Release 06*
