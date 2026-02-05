---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_136802_COMMERCIAL_STRUCTURE"
original_path: "Project_Documentations/00_ROOT/COMMERCIAL_STRUCTURE.md"
migration_date: "2026-01-31"
---

# Commercial Structure

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/COMMERCIAL_STRUCTURE.md`*

---

# Guardian Agent Enterprise - Estrutura Comercial

> **Versão**: 1.0 | **Data**: 2026-01-21 | **Status**: Produção

---

## 🎯 Visão Geral do Modelo de Negócio

O Guardian Agent Enterprise opera com um modelo **SaaS (Software as a Service)** baseado em **tiers de assinatura** com pagamento mensal ou anual. O modelo combina:

1. **Freemium Entry** - Tier Demo gratuito para demonstração
2. **Usage-Based Scaling** - Limites por tier baseados em contas/scans
3. **Feature Gating** - Recursos avançados desbloqueados progressivamente
4. **Enterprise Custom** - Negociação personalizada para grandes clientes

---

## 📊 Sistema de Tiers (5 Níveis)

### Hierarquia Mitológica Egípcia

| Level | Tier           | Realm  | Símbolo | Significado                            |
| :---: | :------------- | :----- | :-----: | :------------------------------------- |
|   0   | **Demo**       | Isis   |   🌙    | O Mundo dos Sonhos - Simulação segura  |
|   1   | **Pro**        | Osiris |   ⚖️    | O Julgamento - AWS real single-account |
|   2   | **Premium**    | Horus  |   👁️    | O Olho que Tudo Vê - Multi-account     |
|   3   | **Ultra**      | Ra     |   ☀️    | O Deus Sol - IA preditiva              |
|   4   | **Enterprise** | Maat   |   ⚡    | A Verdade - Auditoria completa         |

---

## 💰 Tabela de Preços

### Preços Mensais

| Tier       | BRL (Mensal) | USD (Mensal) |  BRL (Anual) | Desconto Anual |
| :--------- | -----------: | -----------: | -----------: | -------------: |
| Demo       |       Grátis |           $0 |       Grátis |              - |
| Pro        |     R$ 49,90 |        $9.99 |    R$ 478,90 |            20% |
| Premium    |    R$ 149,90 |       $29.99 |  R$ 1.439,00 |            20% |
| Ultra      |    R$ 499,90 |       $99.99 |  R$ 4.799,00 |            20% |
| Enterprise |  R$ 1.999,90 |      $399.99 | Sob consulta |     Negociável |

### Métodos de Pagamento

- **PIX** (Brasil) - Desconto 5%
- **USDT/Crypto** - Sem taxa
- **Cartão de Crédito** - Parcelamento 12x
- **Boleto Bancário** - Apenas planos anuais

---

## 🔐 Matriz de Features por Tier

### Tabela de Grades (FEATURE_ID → MIN_TIER)

> **Uso Programático**: `min_tier` indica o tier mínimo para acessar a feature.
> **Grades**: 0=Demo, 1=Pro, 2=Premium, 3=Ultra, 4=Enterprise

| feature_id            | descrição               | min_tier | Demo | Pro | Prem | Ultra | Ent |
| :-------------------- | :---------------------- | :------: | :--: | :-: | :--: | :---: | :-: |
| `scan_demo`           | Scan simulado ISIS      |    0     |  ✅  | ✅  |  ✅  |  ✅   | ✅  |
| `scan_real`           | Scan AWS real           |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |
| `scan_multi_account`  | Multi-account scanning  |    2     |  ❌  | ❌  |  ✅  |  ✅   | ✅  |
| `scan_gcp`            | Scan GCP (THOTH)        |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `scan_azure`          | Scan Azure (AMON)       |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `decrees_view`        | Visualizar decretos     |    0     |  ✅  | ✅  |  ✅  |  ✅   | ✅  |
| `decrees_custom`      | Criar decretos custom   |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `remediate_manual`    | Remediação manual       |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |
| `remediate_auto`      | Auto-remediação         |    2     |  ❌  | ❌  |  ✅  |  ✅   | ✅  |
| `terminate_resources` | Terminar recursos       |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `ai_recommendations`  | Recomendações básicas   |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |
| `ai_predictive`       | IA preditiva            |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `ai_cost_optimize`    | Otimização de custos    |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `ai_anomaly`          | Análise de anomalias    |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `dashboard_basic`     | Dashboard básico        |    0     |  ✅  | ✅  |  ✅  |  ✅   | ✅  |
| `dashboard_realtime`  | Dashboard realtime      |    2     |  ❌  | ❌  |  ✅  |  ✅   | ✅  |
| `reports_basic`       | Relatórios PDF          |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |
| `reports_advanced`    | Relatórios avançados    |    2     |  ❌  | ❌  |  ✅  |  ✅   | ✅  |
| `export_data`         | Exportação de dados     |    2     |  ❌  | ❌  |  ✅  |  ✅   | ✅  |
| `api_access`          | API REST access         |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |
| `sso_integration`     | SSO (SAML/OIDC)         |    4     |  ❌  | ❌  |  ❌  |  ❌   | ✅  |
| `audit_immutable`     | Audit logs imutáveis    |    4     |  ❌  | ❌  |  ❌  |  ❌   | ✅  |
| `white_label`         | White-label             |    4     |  ❌  | ❌  |  ❌  |  ❌   | ✅  |
| `dedicated_support`   | Suporte dedicado 24/7   |    4     |  ❌  | ❌  |  ❌  |  ❌   | ✅  |
| `thoth_schemas`       | GCP schemas access      |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `amon_schemas`        | Azure schemas access    |    3     |  ❌  | ❌  |  ❌  |  ✅   | ✅  |
| `isis_schemas`        | AWS schemas (simulação) |    0     |  ✅  | ✅  |  ✅  |  ✅   | ✅  |
| `osiris_schemas`      | AWS schemas (real)      |    1     |  ❌  | ✅  |  ✅  |  ✅   | ✅  |

### Código Go para Validação

```go
// internal/identity/features.go
var FeatureMinTier = map[string]int{
    "scan_demo":           0, // Demo
    "scan_real":           1, // Pro
    "scan_multi_account":  2, // Premium
    "scan_gcp":            3, // Ultra
    "scan_azure":          3, // Ultra
    "decrees_view":        0, // Demo
    "decrees_custom":      3, // Ultra
    "remediate_manual":    1, // Pro
    "remediate_auto":      2, // Premium
    "terminate_resources": 3, // Ultra
    "ai_recommendations":  1, // Pro
    "ai_predictive":       3, // Ultra
    "ai_cost_optimize":    3, // Ultra
    "dashboard_basic":     0, // Demo
    "dashboard_realtime":  2, // Premium
    "reports_basic":       1, // Pro
    "reports_advanced":    2, // Premium
    "api_access":          1, // Pro
    "sso_integration":     4, // Enterprise
    "audit_immutable":     4, // Enterprise
    "white_label":         4, // Enterprise
    "thoth_schemas":       3, // Ultra
    "amon_schemas":        3, // Ultra
    "isis_schemas":        0, // Demo
    "osiris_schemas":      1, // Pro
}

func CanAccess(feature string, userTier int) bool {
    minTier, exists := FeatureMinTier[feature]
    if !exists {
        return false
    }
    return userTier >= minTier
}
```

### Mapeamento por Categoria

| Categoria      | Features (feature_id)                                                        |
| :------------- | :--------------------------------------------------------------------------- |
| **Scanning**   | scan_demo, scan_real, scan_multi_account, scan_gcp, scan_azure               |
| **Schemas**    | isis_schemas, osiris_schemas, thoth_schemas, amon_schemas                    |
| **Decretos**   | decrees_view, decrees_custom                                                 |
| **Remediação** | remediate_manual, remediate_auto, terminate_resources                        |
| **IA**         | ai_recommendations, ai_predictive, ai_cost_optimize, ai_anomaly              |
| **Dashboard**  | dashboard_basic, dashboard_realtime                                          |
| **Reports**    | reports_basic, reports_advanced, export_data                                 |
| **Enterprise** | sso_integration, audit_immutable, white_label, dedicated_support, api_access |

---

## 📈 Limites por Tier

| Limite            |   Demo |     Pro | Premium |    Ultra | Enterprise |
| :---------------- | -----: | ------: | ------: | -------: | ---------: |
| Contas AWS        |      0 |       1 |      10 |       50 |  Ilimitado |
| Scans/mês         |     10 |     100 |   1,000 |   10,000 |  Ilimitado |
| Recursos/scan     |     50 |     500 |   5,000 |   50,000 |  Ilimitado |
| Retenção findings | 7 dias | 30 dias | 90 dias | 180 dias |   365 dias |
| Usuários          |      1 |       3 |      15 |       50 |  Ilimitado |

---

## 🚀 Jornada de Upgrade (Ascension)

```text
   🌙 Demo (Isis)
        │
        ▼  guardian ascend --tier pro
   ⚖️ Pro (Osiris)
        │
        ▼  guardian ascend --tier premium
   👁️ Premium (Horus)
        │
        ▼  guardian ascend --tier ultra
   ☀️ Ultra (Ra)
        │
        ▼  guardian ascend --tier enterprise
   ⚡ Enterprise (Maat)
```

### Comando CLI para Upgrade

```bash
# Visualizar tier atual
guardian whoami

# Fazer upgrade para Pro
guardian ascend --tier pro

# Upgrade com método específico
guardian ascend --tier premium --method usdt
```

---

## 🎭 Personas de Cliente por Tier

### Demo - O Explorador

- **Perfil**: Desenvolvedor curioso, estudante, avaliador
- **Objetivo**: Conhecer a ferramenta sem compromisso
- **Comportamento**: Testa features, explora interface

### Pro - O Freelancer

- **Perfil**: Consultor independente, startup early-stage
- **Objetivo**: Segurança básica para 1 conta AWS
- **Comportamento**: Scans semanais, remediação manual

### Premium - O Scale-up

- **Perfil**: Empresa em crescimento, múltiplos ambientes
- **Objetivo**: Visibilidade completa + automação
- **Comportamento**: Scans diários, auto-remediação

### Ultra - O CTO/CISO

- **Perfil**: Empresa estabelecida, foco em compliance
- **Objetivo**: IA preditiva + otimização de custos
- **Comportamento**: Monitoramento contínuo, decretos custom

### Enterprise - O Regulado

- **Perfil**: Banco, seguradora, gov, healthcare
- **Objetivo**: Auditoria + SSO + white-label
- **Comportamento**: Compliance frameworks, integração total

---

## 📦 Estrutura MongoDB

### Collections Relacionadas

```text
guardian_agent/
├── tiers                    # Definição dos 5 tiers (5 docs)
├── tier_features_matrix     # Mapeamento feature → min_tier (28 docs)
├── system_context           # Tier atual do usuário
├── organizations            # Organizações por tier
├── subscriptions            # Assinaturas ativas
└── payments                 # Histórico de pagamentos
```

### Features por Tier (no MongoDB)

| Tier       | Level | Features Disponíveis |
| ---------- | ----- | -------------------- |
| Demo       | 0     | 4 features           |
| Pro        | 1     | 10 features          |
| Premium    | 2     | 15 features          |
| Ultra      | 3     | 24 features          |
| Enterprise | 4     | 28 features          |

### Schema: tier_features_matrix

```json
{
  "_id": "scan_gcp",
  "feature_id": "scan_gcp",
  "description": "Scan GCP (THOTH)",
  "category": "scanning",
  "min_tier": 3,
  "tiers": [3, 4],
  "updated_at": "2026-01-22T01:39:46Z"
}
```

### Schema: tiers

```json
{
  "_id": "tier_pro",
  "level": 1,
  "name": "Pro",
  "realm": "Osiris",
  "symbol": "⚖️",
  "price_brl": 49.90,
  "price_usd": 9.99,
  "features_count": 10,
  "all_features": ["scan_demo", "scan_real", ...],
  "limits": { "accounts": 1, "scans_per_month": 100 }
}
```

### Queries de Validação

```javascript
// Verificar acesso a feature
db.tier_features_matrix.findOne({
  feature_id: "thoth_schemas",
  min_tier: { $lte: userTier },
});

// Listar features de um tier
db.tier_features_matrix.find({ min_tier: { $lte: 2 } });

// Features por categoria
db.tier_features_matrix.aggregate([
  { $group: { _id: "$category", count: { $sum: 1 } } },
]);
```

---

## 📊 KPIs Comerciais

### Métricas de Conversão

- **Trial → Pro**: Target 15%
- **Pro → Premium**: Target 25%
- **Premium → Ultra**: Target 20%
- **Churn mensal**: Target < 5%

### Revenue Targets (MRR)

- **Year 1**: R$ 50,000/mês
- **Year 2**: R$ 200,000/mês
- **Year 3**: R$ 1,000,000/mês

---

## 🔗 Referências Técnicas

- **CLI Go**: `src/guardian_cli_go/cmd/guardian-cli/tier_cmd.go`
- **Ascend**: `src/guardian_cli_go/cmd/guardian-cli/ascend_cmd.go`
- **MongoDB**: `guardian_agent.tiers`, `guardian_agent.system_context`
- **API**: `/v1/tiers`, `/v1/subscriptions`

---

> **Guardian Agent Enterprise** - _Segurança Cloud com sabedoria ancestral_ ⚡
