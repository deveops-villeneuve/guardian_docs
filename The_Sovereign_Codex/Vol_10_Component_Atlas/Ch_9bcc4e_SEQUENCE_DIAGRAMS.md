---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_9bcc4e_SEQUENCE_DIAGRAMS"
original_path: "Project_Documentations/07_Components/api/SEQUENCE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Sequence Diagrams

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/api/SEQUENCE_DIAGRAMS.md`*

---

# 🔐 API Layer - Sequence Diagrams

> Diagramas de sequência detalhados da camada API

---

## 1. Device Flow Authentication (RFC 8628)

```mermaid
sequenceDiagram
    autonumber
    participant CLI as Guardian CLI
    participant API as FastAPI Gateway
    participant Redis as Redis Cache
    participant Portal as Web Portal
    participant User as User Browser

    Note over CLI,User: Phase 1: Request Device Code
    CLI->>API: POST /auth/device/authorization
    API->>API: Generate device_code, user_code
    API->>Redis: SETEX device_code:{code} TTL=600
    API-->>CLI: {device_code, user_code, verification_uri}

    Note over CLI,User: Phase 2: User Verification
    CLI->>CLI: Display "Enter code at portal"
    User->>Portal: Navigate to verification_uri
    Portal->>User: Display code input form
    User->>Portal: Enter user_code
    Portal->>API: POST /auth/device/verify
    API->>Redis: GET device_code:{code}
    API->>Redis: SET device_code:{code} status=approved
    Portal-->>User: "Device authorized!"

    Note over CLI,User: Phase 3: Token Exchange
    loop Poll every 5s
        CLI->>API: POST /auth/device/token
        API->>Redis: GET device_code:{code}
        alt pending
            API-->>CLI: {error: "authorization_pending"}
        else approved
            API->>API: Generate JWT
            API->>Redis: DEL device_code:{code}
            API-->>CLI: {access_token, refresh_token}
        end
    end

    Note over CLI,User: Phase 4: Authenticated Requests
    CLI->>API: GET /scans (Authorization: Bearer token)
    API->>API: Validate JWT
    API-->>CLI: {scans: [...]}
```

---

## 2. JWT Token Validation Flow

```mermaid
sequenceDiagram
    autonumber
    participant Client as Client
    participant Middleware as Auth Middleware
    participant JWT as JWT Handler
    participant Redis as Redis Session
    participant Route as Route Handler

    Client->>Middleware: Request + Authorization Header
    Middleware->>Middleware: Extract Bearer token

    alt No token
        Middleware-->>Client: 401 Unauthorized
    end

    Middleware->>JWT: decode_token(token)
    JWT->>JWT: Verify signature (HS256)
    JWT->>JWT: Check expiration

    alt Invalid/Expired
        JWT-->>Middleware: TokenError
        Middleware-->>Client: 401 Unauthorized
    end

    JWT-->>Middleware: {user_id, tier, entitlements}
    Middleware->>Redis: GET session:{user_id}

    alt Session revoked
        Middleware-->>Client: 403 Session Revoked
    end

    Middleware->>Route: request.state.user = UserContext
    Route->>Route: Process request
    Route-->>Client: Response
```

---

## 3. Rate Limiting Flow

```mermaid
sequenceDiagram
    autonumber
    participant Client as Client
    participant RateLimit as Rate Limit Middleware
    participant Redis as Redis
    participant Route as Route Handler

    Client->>RateLimit: Request
    RateLimit->>RateLimit: Extract client_ip/user_id
    RateLimit->>Redis: INCR ratelimit:{key}
    Redis-->>RateLimit: current_count

    alt First request in window
        RateLimit->>Redis: EXPIRE ratelimit:{key} 60
    end

    alt count > limit
        RateLimit-->>Client: 429 Too Many Requests
        Note over RateLimit,Client: Retry-After: X seconds
    else under limit
        RateLimit->>Route: Forward request
        Route-->>Client: Response
    end
```

---

## 4. mTLS Certificate Flow (Enterprise)

```mermaid
sequenceDiagram
    autonumber
    participant CLI as CLI (Enterprise)
    participant API as API Gateway
    participant CA as CA Service
    participant DB as MongoDB

    Note over CLI,DB: Phase 1: CSR Submission
    CLI->>CLI: Generate private key + CSR
    CLI->>API: POST /auth/login {email, csr_pem}
    API->>DB: Verify user is Enterprise tier
    API->>CA: sign_certificate(csr_pem)
    CA->>CA: Sign with CA private key
    CA-->>API: signed_certificate
    API->>DB: Store certificate_serial
    API-->>CLI: {certificate_pem, ca_chain}

    Note over CLI,DB: Phase 2: mTLS Connection
    CLI->>CLI: Configure TLS with cert + key
    CLI->>API: Request (mTLS handshake)
    API->>API: Verify client certificate
    API->>DB: Lookup by certificate_serial
    API->>API: Attach user context
    API-->>CLI: Response
```

---

## Estrutura de Arquivos

```
src/api/
├── main.py                     # FastAPI app
├── core/
│   └── config.py               # Settings
├── routes/
│   ├── auth.py                 # Diagrams 1, 4
│   ├── scans.py
│   ├── findings.py
│   └── admin.py
├── services/
│   ├── auth_service.py         # Diagram 1
│   ├── jwt_handler.py          # Diagram 2
│   └── ca_service.py           # Diagram 4
└── middleware/
    ├── auth.py                 # Diagram 2
    └── rate_limit.py           # Diagram 3
```
