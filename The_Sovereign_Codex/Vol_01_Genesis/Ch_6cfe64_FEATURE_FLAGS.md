---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_6cfe64_FEATURE_FLAGS"
original_path: "Project_Documentations/04_Architecture/00_business/FEATURE_FLAGS.md"
migration_date: "2026-01-31"
---

# Feature Flags

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/00_business/FEATURE_FLAGS.md`*

---

# 🚩 Feature Flags & Entitlements

> Sistema de Feature Flags baseado em Tier

## Visão Geral

O Guardian Agent usa um sistema de **Entitlements** para controlar acesso a funcionalidades baseado no Tier do usuário.

---

## Tiers

| Tier | Preço | Público |
|------|-------|---------|
| **Demo** | Gratuito | Avaliação |
| **Pro** | $99/mês | Times pequenos |
| **Enterprise** | Custom | Organizações |

---

## Matriz de Entitlements

| Feature Flag | Demo | Pro | Enterprise |
|--------------|:----:|:---:|:----------:|
| `sandbox_access` | ✅ | ✅ | ✅ |
| `cloud_access` | ❌ | ✅ | ✅ |
| `oracle_view` | ❌ | ✅ | ✅ |
| `remediation` | ❌ | ❌ | ✅ |
| `multi_account` | ❌ | ❌ | ✅ |
| `mtls_auth` | ❌ | ❌ | ✅ |
| `custom_policies` | ❌ | ❌ | ✅ |
| `audit_stream` | ❌ | ✅ | ✅ |
| `api_access` | ❌ | ✅ | ✅ |
| `export_reports` | ✅ | ✅ | ✅ |

---

## Definição em Código

### UserTier (Python)
```python
# src/guardian_agent/core/identity/models.py

class UserTier(str, Enum):
    DEMO = "demo"
    PRO = "pro"
    ENTERPRISE = "enterprise"

class UserEntitlements(BaseModel):
    tier: UserTier
    entitlements: list[str]
    organization_id: str | None = None

    def has_entitlement(self, feature: str) -> bool:
        return feature in self.entitlements

    @classmethod
    def for_tier(cls, tier: UserTier) -> "UserEntitlements":
        entitlements_map = {
            UserTier.DEMO: ["sandbox_access", "export_reports"],
            UserTier.PRO: [
                "sandbox_access", "cloud_access", "oracle_view",
                "audit_stream", "api_access", "export_reports"
            ],
            UserTier.ENTERPRISE: [
                "sandbox_access", "cloud_access", "oracle_view",
                "remediation", "multi_account", "mtls_auth",
                "custom_policies", "audit_stream", "api_access",
                "export_reports"
            ]
        }
        return cls(tier=tier, entitlements=entitlements_map[tier])
```

### Middleware (Go)
```go
// internal/middleware/entitlements.go

func CheckEntitlement(required string) func(http.Handler) http.Handler {
    return func(next http.Handler) http.Handler {
        return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
            user := GetUserFromContext(r.Context())

            if !hasEntitlement(user.Entitlements, required) {
                http.Error(w, "Feature not available for your tier", 403)
                return
            }

            next.ServeHTTP(w, r)
        })
    }
}
```

---

## Armazenamento

### MongoDB (users collection)
```javascript
{
  "user_id": "uuid",
  "email": "user@example.com",
  "tier": "pro",
  "entitlements": [
    "sandbox_access",
    "cloud_access",
    "oracle_view",
    "audit_stream",
    "api_access",
    "export_reports"
  ],
  // ...
}
```

### JWT Claims
```json
{
  "sub": "user@example.com",
  "tier": "pro",
  "entitlements": ["cloud_access", "oracle_view", ...],
  "exp": 1703654400
}
```

---

## Uso nos Endpoints

### FastAPI
```python
@router.get("/scans")
async def list_scans(
    current_user: UserEntitlements = Depends(verify_token)
):
    if not current_user.has_entitlement("cloud_access"):
        raise HTTPException(403, "Cloud access required")
    # ...
```

### Go CLI
```go
func requireEntitlement(required string) error {
    user := auth.GetCurrentUser()
    if !user.HasEntitlement(required) {
        return fmt.Errorf("Feature '%s' requires upgrade", required)
    }
    return nil
}
```

---

## Upgrade Flow

```mermaid
sequenceDiagram
    participant User
    participant CLI
    participant API
    participant Stripe

    User->>CLI: guardian-cli admin upgrade --tier pro
    CLI->>API: POST /billing/upgrade
    API->>Stripe: Create checkout session
    Stripe-->>API: Session URL
    API-->>CLI: {checkout_url}
    CLI->>User: Open browser to checkout
    User->>Stripe: Complete payment
    Stripe->>API: Webhook: payment_success
    API->>API: Update user.tier = "pro"
    API->>API: Update user.entitlements
```

---

## Feature Flags Dinâmicas

Para features experimentais, usamos Redis:

```
Key: feature_flag:{feature_name}
Value: JSON {
  "enabled": true,
  "percentage": 10,  // Rollout percentage
  "tiers": ["enterprise"],
  "users": ["specific@email.com"]
}
```

### Verificação
```python
async def is_feature_enabled(feature: str, user: UserEntitlements) -> bool:
    # 1. Check static entitlements
    if user.has_entitlement(feature):
        return True

    # 2. Check dynamic flags in Redis
    flag = await redis.get(f"feature_flag:{feature}")
    if flag:
        flag_data = json.loads(flag)
        if user.email in flag_data.get("users", []):
            return True
        if user.tier in flag_data.get("tiers", []):
            return True

    return False
```
