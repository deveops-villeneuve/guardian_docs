---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_6b43b9_AUTH_JOURNEY"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/AUTH_JOURNEY.md"
migration_date: "2026-01-31"
---

# Auth Journey

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/AUTH_JOURNEY.md`*

---

# 🔐 Authentication Journey

> **Jornada de Autenticação: Device Flow, OAuth (Google, LinkedIn)**

Este documento mapeia a jornada completa de autenticação do Guardian Agent.

---

## 🎯 Visão Geral

```
┌─────────────────────────────────────────────────────────────┐
│                  AUTHENTICATION METHODS                      │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐         │
│  │  📧 Email   │  │  🔗 Google  │  │  💼 LinkedIn │         │
│  │  Password   │  │   OAuth     │  │   OAuth      │         │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘         │
│         │                │                │                  │
│         └────────────────┼────────────────┘                  │
│                          ▼                                   │
│              ┌─────────────────────┐                        │
│              │   JWT Token         │                        │
│              │   (Access + Refresh)│                        │
│              └──────────┬──────────┘                        │
│                         │                                    │
│         ┌───────────────┼───────────────┐                   │
│         ▼               ▼               ▼                   │
│    ┌─────────┐    ┌─────────┐    ┌─────────┐               │
│    │  🌐 Web │    │  💻 CLI │    │  🤖 Bot │               │
│    └─────────┘    └─────────┘    └─────────┘               │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔑 Métodos de Autenticação

### 1. Email/Password

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant B as Backend
    participant DB as Database

    U->>F: Enter email/password
    F->>B: POST /auth/login
    B->>DB: Verify credentials
    DB-->>B: User data
    B->>B: Generate JWT
    B-->>F: { access_token, refresh_token }
    F->>F: Store tokens
    F-->>U: Redirect to dashboard
```

---

### 2. Google OAuth

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant G as Google OAuth
    participant B as Backend
    participant DB as Database

    U->>F: Click "Sign in with Google"
    F->>G: Redirect to Google consent
    G->>G: User authorizes
    G-->>F: Authorization code
    F->>B: POST /auth/google/callback
    B->>G: Exchange code for tokens
    G-->>B: { access_token, id_token }
    B->>G: GET /userinfo
    G-->>B: { email, name, picture }
    B->>DB: Find or create user
    B->>B: Generate JWT
    B-->>F: { access_token, refresh_token }
    F-->>U: Redirect to dashboard
```

**Google OAuth Configuration:**

```python
# config/oauth.py

GOOGLE_OAUTH_CONFIG = {
    "client_id": os.getenv("GOOGLE_CLIENT_ID"),
    "client_secret": os.getenv("GOOGLE_CLIENT_SECRET"),
    "authorize_url": "https://accounts.google.com/o/oauth2/v2/auth",
    "token_url": "https://oauth2.googleapis.com/token",
    "userinfo_url": "https://www.googleapis.com/oauth2/v3/userinfo",
    "scopes": ["openid", "email", "profile"],
    "redirect_uri": f"{BASE_URL}/auth/google/callback"
}
```

---

### 3. LinkedIn OAuth

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant L as LinkedIn OAuth
    participant B as Backend
    participant DB as Database

    U->>F: Click "Sign in with LinkedIn"
    F->>L: Redirect to LinkedIn consent
    L->>L: User authorizes
    L-->>F: Authorization code
    F->>B: POST /auth/linkedin/callback
    B->>L: Exchange code for tokens
    L-->>B: { access_token }
    B->>L: GET /v2/me + /v2/emailAddress
    L-->>B: { firstName, lastName, email }
    B->>DB: Find or create user
    B->>B: Generate JWT
    B-->>F: { access_token, refresh_token }
    F-->>U: Redirect to dashboard
```

**LinkedIn OAuth Configuration:**

```python
# config/oauth.py

LINKEDIN_OAUTH_CONFIG = {
    "client_id": os.getenv("LINKEDIN_CLIENT_ID"),
    "client_secret": os.getenv("LINKEDIN_CLIENT_SECRET"),
    "authorize_url": "https://www.linkedin.com/oauth/v2/authorization",
    "token_url": "https://www.linkedin.com/oauth/v2/accessToken",
    "profile_url": "https://api.linkedin.com/v2/me",
    "email_url": "https://api.linkedin.com/v2/emailAddress",
    "scopes": ["r_liteprofile", "r_emailaddress"],
    "redirect_uri": f"{BASE_URL}/auth/linkedin/callback"
}
```

---

## 📱 Device Flow (CLI Authentication)

O Device Flow é usado para autenticar dispositivos sem browser (CLI, IoT).

```mermaid
sequenceDiagram
    participant CLI as Guardian CLI
    participant B as Backend
    participant U as User
    participant BR as Browser

    CLI->>B: POST /auth/device/code
    B-->>CLI: { device_code, user_code, verification_uri }
    CLI->>CLI: Display user_code
    CLI->>CLI: "Visit: https://guardian.dev/activate"
    CLI->>CLI: "Enter code: ABCD-1234"

    Note over CLI,BR: User opens browser

    U->>BR: Navigate to verification_uri
    BR->>B: GET /auth/device/activate
    U->>BR: Enter user_code
    BR->>B: POST /auth/device/verify
    U->>BR: Login (email/Google/LinkedIn)
    BR->>B: Authorize device
    B-->>BR: "Device authorized!"

    Note over CLI,B: CLI polls for token

    loop Polling (every 5s)
        CLI->>B: POST /auth/device/token
        B-->>CLI: pending | authorized
    end

    B-->>CLI: { access_token, refresh_token }
    CLI->>CLI: Store credentials
    CLI-->>U: "✓ Authentication successful!"
```

### Device Flow Endpoints

```python
# POST /auth/device/code
{
    "device_code": "GmRhmhcxhwAzkoEqiMEg_DnyEysNkuNhszIySk9eS",
    "user_code": "ABCD-1234",
    "verification_uri": "https://guardian.dev/activate",
    "verification_uri_complete": "https://guardian.dev/activate?code=ABCD-1234",
    "expires_in": 900,
    "interval": 5
}
```

```python
# POST /auth/device/token (polling)
{
    "grant_type": "urn:ietf:params:oauth:grant-type:device_code",
    "device_code": "GmRhmhcxhwAzkoEqiMEg_DnyEysNkuNhszIySk9eS",
    "client_id": "guardian-cli"
}
```

---

## 🖥️ Device Flow - Tela de Ativação

```
┌─────────────────────────────────────────────────────────────┐
│                                                              │
│                    GUARDIAN AGENT                            │
│                   Device Activation                          │
│                                                              │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                                                        │ │
│  │   Enter the code displayed on your device:             │ │
│  │                                                        │ │
│  │   ┌────────────────────────────────────────────────┐  │ │
│  │   │                  ABCD-1234                     │  │ │
│  │   └────────────────────────────────────────────────┘  │ │
│  │                                                        │ │
│  │   [  Activate Device  ]                               │ │
│  │                                                        │ │
│  │   ────────────────────────────────────────────────    │ │
│  │                                                        │ │
│  │   Not logged in yet?                                  │ │
│  │                                                        │ │
│  │   [🔗 Sign in with Google]                            │ │
│  │   [💼 Sign in with LinkedIn]                          │ │
│  │   [📧 Sign in with Email]                             │ │
│  │                                                        │ │
│  └────────────────────────────────────────────────────────┘ │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔗 OAuth Componentes TO-BE

```mermaid
flowchart TB
    subgraph FRONTEND["🌐 Frontend Components"]
        LOGIN["LoginPage"]
        OAUTH_BTN["OAuthButtons<br/>• GoogleButton<br/>• LinkedInButton"]
        DEVICE["DeviceActivation"]
    end

    subgraph BACKEND["🔧 Backend Services"]
        AUTH_SVC["AuthService"]
        OAUTH_SVC["OAuthService<br/>• GoogleProvider<br/>• LinkedInProvider"]
        DEVICE_SVC["DeviceFlowService"]
        JWT_SVC["JWTService"]
    end

    subgraph EXTERNAL["🌐 External"]
        GOOGLE["Google OAuth"]
        LINKEDIN["LinkedIn OAuth"]
    end

    LOGIN --> OAUTH_BTN
    LOGIN --> DEVICE
    OAUTH_BTN --> AUTH_SVC
    AUTH_SVC --> OAUTH_SVC
    OAUTH_SVC --> GOOGLE
    OAUTH_SVC --> LINKEDIN
    DEVICE --> DEVICE_SVC
    AUTH_SVC --> JWT_SVC

    style FRONTEND fill:#e3f2fd,stroke:#1565c0
    style BACKEND fill:#e8f5e9,stroke:#2e7d32
    style EXTERNAL fill:#f3e5f5,stroke:#7b1fa2
```

---

## 📊 Modelo de Dados - User Auth

```python
class User(BaseModel):
    id: str
    email: str
    password_hash: Optional[str]  # Null for OAuth users

    # OAuth providers
    google_id: Optional[str]
    linkedin_id: Optional[str]

    # Profile
    name: str
    picture: Optional[str]

    # Subscription
    tier: Tier

    # Timestamps
    created_at: datetime
    last_login: datetime

class DeviceCode(BaseModel):
    device_code: str
    user_code: str
    user_id: Optional[str]  # Set when authorized
    expires_at: datetime
    status: str  # pending, authorized, expired
```

---

## 🔐 Variáveis de Ambiente

```bash
# Google OAuth
GOOGLE_CLIENT_ID=xxx.apps.googleusercontent.com
GOOGLE_CLIENT_SECRET=xxx

# LinkedIn OAuth
LINKEDIN_CLIENT_ID=xxx
LINKEDIN_CLIENT_SECRET=xxx

# JWT
JWT_SECRET=xxx
JWT_ALGORITHM=HS256
JWT_ACCESS_TOKEN_EXPIRE_MINUTES=30
JWT_REFRESH_TOKEN_EXPIRE_DAYS=7
```

---

## 🔗 Referências

- [PAYMENT_JOURNEY.md](./PAYMENT_JOURNEY.md)
- [FRONTEND_JOURNEY.md](./FRONTEND_JOURNEY.md)
- [Google OAuth Docs](https://developers.google.com/identity/protocols/oauth2)
- [LinkedIn OAuth Docs](https://docs.microsoft.com/en-us/linkedin/shared/authentication/authorization-code-flow)

---

*Atualizado: 2026-01-02 | Release 06*
