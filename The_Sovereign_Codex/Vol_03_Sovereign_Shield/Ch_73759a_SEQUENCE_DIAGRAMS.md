---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_73759a_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/identity/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/07_Components/identity/SEQUENCE_DIAGRAMS.md`*

---

# 🆔 Identity Module - Sequence Diagrams

> Diagramas de sequência do módulo de identidade e entitlements

---

## 1. Tier-Based Access Control

```mermaid
sequenceDiagram
    autonumber
    participant Client as Client
    participant API as API Gateway
    participant Auth as Auth Middleware
    participant Entitlements as Entitlements Service
    participant Route as Protected Route

    Client->>API: Request + JWT
    API->>Auth: Validate token
    Auth->>Auth: Decode JWT
    Auth->>Entitlements: get_entitlements(user_id)

    Entitlements->>Entitlements: Lookup user tier
    Entitlements->>Entitlements: Map tier to features

    Note over Entitlements: Demo: [sandbox_access]<br/>Pro: [cloud_access, oracle_view]<br/>Enterprise: [all features]

    Entitlements-->>Auth: {tier, entitlements[], org_id}
    Auth->>Route: request.state.user = context

    Route->>Route: Check required_entitlement

    alt Has entitlement
        Route->>Route: Execute logic
        Route-->>Client: Success response
    else Missing entitlement
        Route-->>Client: 403 Feature not available
    end
```

---

## 2. Session Management

```mermaid
sequenceDiagram
    autonumber
    participant Client as Client
    participant API as API
    participant Cache as Session Cache
    participant DB as MongoDB
    participant Events as Event Bus

    Note over Client,Events: Login creates session
    Client->>API: POST /auth/login
    API->>API: Validate credentials
    API->>DB: GET user
    DB-->>API: user_data

    API->>Cache: create_session(user_id)
    Cache->>Cache: Generate session_id
    Cache->>Cache: SETEX session:{id} TTL=3600
    Cache-->>API: session_id

    API->>Events: PUBLISH session:created
    API-->>Client: {access_token (contains session_id)}

    Note over Client,Events: Subsequent requests
    Client->>API: Request + token
    API->>Cache: GET session:{id}

    alt Session valid
        Cache-->>API: session_data
        API->>API: Process request
    else Session expired/revoked
        Cache-->>API: null
        API-->>Client: 401 Session invalid
    end

    Note over Client,Events: Logout
    Client->>API: POST /auth/logout
    API->>Cache: DEL session:{id}
    API->>Events: PUBLISH session:destroyed
    API-->>Client: Success
```

---

## 3. Organization Multi-Tenancy

```mermaid
sequenceDiagram
    autonumber
    participant Admin as Org Admin
    participant API as API
    participant Org as Organization Service
    participant DB as MongoDB
    participant AWS as AWS Organizations

    Admin->>API: POST /organizations {aws_org_id}
    API->>Org: create_organization(params)

    Org->>AWS: DescribeOrganization(org_id)
    AWS-->>Org: org_details

    Org->>AWS: ListAccounts(org_id)
    AWS-->>Org: accounts[]

    Org->>DB: INSERT organization

    loop For each account
        Org->>DB: INSERT org_account
    end

    Org-->>API: organization_created
    API-->>Admin: {org_id, accounts}

    Note over Admin,AWS: Adding users to org
    Admin->>API: POST /organizations/{org_id}/members
    API->>DB: UPDATE user SET organization_id
    API->>API: Grant org entitlements
    API-->>Admin: Member added
```

---

## 4. Feature Flag Evaluation

```mermaid
sequenceDiagram
    autonumber
    participant Code as Application Code
    participant FF as Feature Flags
    participant Cache as Redis Cache
    participant Config as Config Store

    Code->>FF: is_feature_enabled("auto_remediation", user)
    FF->>FF: Get user tier

    FF->>Cache: GET feature_flag:auto_remediation

    alt Cache hit
        Cache-->>FF: flag_config
    else Cache miss
        FF->>Config: load_flag("auto_remediation")
        Config-->>FF: {enabled_tiers: ["enterprise"], rollout: 100}
        FF->>Cache: SETEX feature_flag:* TTL=300
    end

    FF->>FF: Evaluate rules

    alt Tier in enabled_tiers
        FF->>FF: Check rollout percentage
        alt Within rollout
            FF-->>Code: true
        else Outside rollout
            FF-->>Code: false
        end
    else Tier not enabled
        FF-->>Code: false
    end

    Code->>Code: Execute or skip feature
```

---

## 5. Entitlement Upgrade Flow

```mermaid
sequenceDiagram
    autonumber
    participant User as User
    participant Portal as Billing Portal
    participant Payment as Payment Service
    participant API as API
    participant DB as MongoDB
    participant Cache as Redis

    User->>Portal: Upgrade to Pro
    Portal->>Payment: Process payment
    Payment-->>Portal: payment_success

    Portal->>API: POST /users/{id}/upgrade {tier: "pro"}
    API->>DB: UPDATE user SET tier = "pro"

    API->>API: Calculate new entitlements
    Note over API: [sandbox_access, cloud_access,<br/>oracle_view, api_access]

    API->>DB: UPDATE user SET entitlements = [...]
    API->>Cache: DEL user_cache:{id}
    API->>Cache: DEL entitlements:{id}

    API-->>Portal: {tier: "pro", entitlements: [...]}
    Portal-->>User: "Welcome to Pro! 🎉"

    Note over User,Cache: Next request has new entitlements
    User->>API: Request (uses new tier)
    API->>Cache: GET entitlements:{id} (miss)
    API->>DB: GET user entitlements
    API->>Cache: SET entitlements:{id}
    API->>API: Process with Pro features
```

---

## Estrutura de Arquivos

```
src/guardian_agent/core/
├── __init__.py
└── identity/
    ├── __init__.py
    ├── models.py                # UserTier, UserEntitlements
    └── cache.py                 # Session cache

src/api/
├── services/
│   ├── auth_service.py          # Diagram 2
│   └── jwt_handler.py
└── middleware/
    ├── auth.py                  # Diagram 1
    ├── authorization.py         # Diagram 1
    └── entitlements.py          # Diagram 4

src/guardian_cli_go/internal/
└── middleware/
    └── entitlements.go          # Diagram 4 (Go version)
```

---

## Tier Entitlements Matrix

| Entitlement | Demo | Pro | Enterprise |
|-------------|:----:|:---:|:----------:|
| `sandbox_access` | ✅ | ✅ | ✅ |
| `cloud_access` | ❌ | ✅ | ✅ |
| `oracle_view` | ❌ | ✅ | ✅ |
| `api_access` | ❌ | ✅ | ✅ |
| `export_reports` | ❌ | ✅ | ✅ |
| `remediation` | ❌ | ❌ | ✅ |
| `multi_account` | ❌ | ❌ | ✅ |
| `mtls_auth` | ❌ | ❌ | ✅ |
| `custom_policies` | ❌ | ❌ | ✅ |
| `audit_stream` | ❌ | ❌ | ✅ |
