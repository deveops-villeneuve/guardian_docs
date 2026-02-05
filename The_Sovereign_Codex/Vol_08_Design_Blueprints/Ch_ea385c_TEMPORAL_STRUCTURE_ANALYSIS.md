---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_ea385c_TEMPORAL_STRUCTURE_ANALYSIS"
original_path: "Project_Documentations/05_Design/Temporal/TEMPORAL_STRUCTURE_ANALYSIS.md"
migration_date: "2026-01-31"
---

# Temporal Structure Analysis

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/Temporal/TEMPORAL_STRUCTURE_ANALYSIS.md`*

---

# Análise Temporal.io vs Guardian Agent

> Comparação estrutural e recomendações de organização

## 📊 Overview Temporal.io

**Total:** 190 repositórios
**Categoria:** Durable Execution System
**Stars (principal):** 17k+

### Estrutura Organizacional Temporal.io

```
temporalio/
├── CORE
│   ├── temporal              # 17k★ Server principal (Go)
│   ├── sdk-core              # 385★ Core SDK (Rust)
│   └── api                   # 124★ Protobuf/gRPC definitions
│
├── SDKs (Multi-language)
│   ├── sdk-go                # 793★ Go SDK
│   ├── sdk-python            # 922★ Python SDK
│   ├── sdk-typescript        # 742★ TypeScript SDK
│   ├── sdk-ruby              # 173★ Ruby SDK
│   ├── sdk-java              # Java SDK
│   ├── sdk-dotnet            # .NET SDK
│   └── sdk-php               # PHP SDK
│
├── API BINDINGS
│   ├── api-go                # Go API bindings
│   └── api-* (por linguagem)
│
├── CLI & TOOLS
│   ├── cli                   # CLI novo
│   ├── tctl                  # 50★ CLI legacy
│   └── temporal-worker-controller # 120★ K8s controller
│
├── UI
│   └── ui                    # 320★ Web UI
│
├── INFRASTRUCTURE
│   ├── docker-builds         # Docker images
│   ├── helm-charts           # 484★ Helm charts
│   └── s2s-proxy             # Multi-cluster proxy
│
├── SAMPLES (por linguagem)
│   ├── samples-go            # 652★ Go samples
│   ├── samples-typescript    # TS samples
│   ├── samples-python        # Python samples
│   ├── samples-ruby          # Ruby samples
│   └── samples-java          # Java samples
│
├── EDUCATION
│   ├── documentation         # 131★ Docusaurus docs
│   ├── temporal-learning     # Learning resources
│   ├── edu-101-*-code        # Course code
│   ├── edu-102-*-code        # Advanced course
│   └── edu-ai-workshop-*     # AI workshops
│
└── DEMOS
    ├── temporal-ecommerce    # E-commerce demo
    └── spring-boot-demo      # Spring Boot demo
```

---

## 🔍 Comparação com Guardian Agent

### Estrutura Atual Guardian Agent (Monorepo)

```
guardian_agent_enterprise/
├── src/guardian_agent/       # Backend Python
├── cmd/guardian/             # CLI Go
├── internal/                 # Core Go
├── pkg/                      # Libraries Go
├── guardian-panopticon/      # Frontend Next.js
├── infrastructure/           # Docker, K8s, Helm
├── tests/                    # All tests
└── Project_Documentations/   # Docs
```

### Mapeamento Temporal → Guardian

| Temporal | Guardian Atual | Recomendação |
|----------|----------------|--------------|
| `temporal` (core) | `src/guardian_agent/` | ✅ Equivalente |
| `sdk-*` | N/A | ❌ **GAP: SDKs externos** |
| `api` (protobuf) | `src/guardian_agent/grpc/` | ⚠️ Interno, não separado |
| `cli` / `tctl` | `cmd/guardian/` | ✅ Equivalente |
| `ui` | `guardian-panopticon/` | ✅ Equivalente |
| `helm-charts` | `infrastructure/helm/` | ⚠️ Interno |
| `docker-builds` | `infrastructure/podman/` | ⚠️ Interno |
| `samples-*` | `examples/` | ⚠️ Mínimo |
| `documentation` | `Project_Documentations/` | ⚠️ Interno, não Docusaurus |
| `*-demo` | N/A | ❌ **GAP: Demos** |

---

## 🎯 Gaps Identificados

### 1. Multi-Repo vs Monorepo

| Aspecto | Temporal (Multi) | Guardian (Mono) | Recomendação |
|---------|------------------|-----------------|--------------|
| Versionamento | Independente | Acoplado | Considerar separação |
| CI/CD | Por repo | Centralizado | OK para tamanho atual |
| Contribuições | Menor barreira | Maior barreira | OK |
| Manutenção | Mais overhead | Mais simples | ✅ Manter monorepo |

### 2. SDKs Externos (Alta Prioridade)

**Temporal tem SDKs em 7 linguagens. Guardian não tem SDKs públicos.**

**Recomendação:** Criar SDKs para integração externa:

```
guardian-sdk-python/    # SDK para desenvolvedores Python
guardian-sdk-go/        # SDK para desenvolvedores Go
guardian-sdk-typescript/# SDK para desenvolvedores TS
```

### 3. API Definitions

**Temporal:** API protobuf separada, versionada, documentada.
**Guardian:** gRPC interno, não documentado publicamente.

**Recomendação:**

```
guardian-api/           # Protobuf definitions
├── proto/
│   ├── guardian/v1/    # API versão 1
│   └── guardian/v2/    # Future
└── docs/               # API docs
```

### 4. Samples & Demos

**Temporal:** Samples por linguagem + demos de e-commerce.
**Guardian:** Básico.

**Recomendação:**

```
guardian-samples/
├── python/
│   ├── basic-scan/
│   ├── decree-enforcement/
│   └── custom-scanner/
├── go/
└── terraform/
```

### 5. Education & Learning

**Temporal:** Cursos edu-101, edu-102, workshops.
**Guardian:** Documentação técnica apenas.

**Recomendação:**

```
guardian-learning/
├── courses/
│   ├── 101-getting-started/
│   ├── 102-advanced-security/
│   └── 103-compliance/
├── workshops/
│   └── ai-security-workshop/
└── certifications/
```

---

## 📋 Plano de Ação

### Fase 1: Quick Wins (Sem novo repo)

| Ação | Esforço | Impacto |
|------|---------|---------|
| Criar `examples/` rico | 2d | Alto |
| Publicar API docs | 1d | Alto |
| Criar demo interativo (ISIS) | 1d | Alto |

### Fase 2: Separação Estratégica (Novos repos)

| Repo | Descrição | Prioridade |
|------|-----------|------------|
| `guardian-api` | Protobuf definitions | P1 |
| `guardian-sdk-python` | SDK público | P1 |
| `guardian-helm-charts` | Charts públicos | P2 |
| `guardian-samples` | Exemplos por linguagem | P2 |
| `guardian-docs` | Docusaurus site | P3 |

### Fase 3: Ecosystem Growth

| Repo | Descrição | Prioridade |
|------|-----------|------------|
| `guardian-learning` | Cursos e workshops | P3 |
| `guardian-terraform-provider` | Terraform provider | P2 |
| `guardian-github-action` | GitHub Action | P1 |
| `guardian-vscode-extension` | VS Code extension | P3 |

---

## 🏗️ Arquitetura Proposta (Temporal-inspired)

```
github.com/guardian-security/
│
├── guardian                    # 🔥 Core server (monorepo atual)
│   ├── src/guardian_agent/     # Python backend
│   ├── cmd/guardian/           # Go CLI
│   ├── internal/               # Go core
│   └── guardian-panopticon/    # Next.js UI
│
├── guardian-api                # 📜 API definitions
│   ├── proto/                  # Protobuf
│   ├── openapi/               # OpenAPI specs
│   └── docs/                  # API documentation
│
├── guardian-sdk-python         # 🐍 Python SDK
├── guardian-sdk-go             # 🐹 Go SDK
├── guardian-sdk-typescript     # 💙 TypeScript SDK
│
├── guardian-helm-charts        # ⎈ Helm charts
├── guardian-docker             # 🐳 Docker images
│
├── guardian-samples            # 📚 Code samples
│   ├── python/
│   ├── go/
│   └── terraform/
│
├── guardian-learning           # 🎓 Education
│   ├── courses/
│   └── workshops/
│
└── guardian-integrations       # 🔗 Integrations
    ├── terraform-provider/
    ├── github-action/
    └── vscode-extension/
```

---

## 📈 Benefícios da Reestruturação

| Benefício | Impacto |
|-----------|---------|
| SDKs públicos | 📈 Adoção +300% |
| API documentada | 📈 Integrações +200% |
| Samples & demos | 📈 Onboarding -50% tempo |
| Learning content | 📈 Comunidade +500% |
| Helm charts público | 📈 Enterprise adoption |
| GitHub Actions | 📈 CI/CD integrations |

---

## ⚡ Próximos Passos Imediatos

1. **[P0]** Criar `examples/` completo no monorepo
2. **[P0]** Documentar API pública (OpenAPI)
3. **[P1]** Extrair `guardian-api` como repo separado
4. **[P1]** Criar `guardian-sdk-python` mínimo viável
5. **[P2]** Publicar `guardian-helm-charts`
6. **[P2]** Criar GitHub Action para CI/CD

---

*Análise: Guardian Agent vs Temporal.io*
*Data: 2026-01-03*
