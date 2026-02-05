---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_da4c33_API_ENDPOINTS"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/api/API_ENDPOINTS.md"
migration_date: "2026-01-31"
---

# Api Endpoints

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/api/API_ENDPOINTS.md`*

---

# 🌐 API Architecture - Guardian Agent

> FastAPI Backend - Endpoints e Serviços

## Visão Geral

```
src/api/
├── main.py                 # Aplicação FastAPI
├── core/
│   └── config.py          # Configurações
├── routes/
│   ├── auth.py            # Autenticação (Device Flow)
│   ├── scans.py           # Gerenciamento de varreduras
│   ├── findings.py        # Achados de segurança
│   ├── resources.py       # Recursos AWS
│   └── reports.py         # Relatórios
├── services/
│   ├── auth_service.py    # Lógica de autenticação
│   ├── scan_orchestrator.py
│   ├── findings_service.py
│   └── resource_analyzer.py
└── middleware/
    ├── auth.py            # JWT validation
    ├── rate_limit.py      # Rate limiting
    └── security.py        # CORS, headers
```

---

## Endpoints

### Authentication (`/auth`)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| POST | `/login` | Login com email, retorna JWT |
| POST | `/device/authorization` | Inicia Device Flow (RFC 8628) |
| POST | `/device/token` | Poll para token |
| GET | `/device/activate` | Portal de ativação |
| POST | `/device/activate` | Submete código |
| GET | `/entitlements` | Retorna capacidades do usuário |

### Scans (`/scans`)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| POST | `/` | Inicia nova varredura |
| GET | `/` | Lista varreduras |
| GET | `/{job_id}` | Status do scan |
| DELETE | `/{job_id}` | Cancela scan |
| GET | `/{job_id}/logs` | Logs em streaming |

### Findings (`/findings`)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/` | Lista findings com filtros |
| GET | `/{finding_id}` | Detalhes do finding |
| GET | `/summary/by-severity` | Agregação por severidade |
| GET | `/summary/by-service` | Agregação por serviço |

### Resources (`/resources`)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| GET | `/` | Lista recursos inventariados |
| GET | `/{resource_id}` | Detalhes do recurso |
| GET | `/summary` | Resumo por serviço |

---

## Modelos Pydantic

### ScanRequest
```python
class ScanRequest(BaseModel):
    account_id: str
    services: list[str]              # ["ec2", "s3", "iam"]
    regions: list[str]               # ["us-east-1"]
    scan_type: str = "full_discovery"
    compliance_framework: str = "cis"
    priority: str = "normal"
```

### ScanResponse
```python
class ScanResponse(BaseModel):
    job_id: str
    status: str                      # PENDING, RUNNING, COMPLETED
    message: str
    estimated_duration: str
    _links: dict[str, str]
```

### FindingDetails
```python
class FindingDetails(BaseModel):
    finding_id: str
    job_id: str
    account_id: str
    service: str
    resource_id: str
    resource_type: str
    region: str
    severity: str                    # CRITICAL, HIGH, MEDIUM, LOW
    title: str
    compliance_score: float
    security_issues: list[dict]
    compliance_details: dict
    intelligence: dict
    remediation: str
    scan_timestamp: str
    status: str                      # OPEN, RESOLVED, SUPPRESSED
```

---

## Autenticação

### Device Flow (RFC 8628)

```mermaid
sequenceDiagram
    participant CLI as Go CLI
    participant API as FastAPI
    participant Browser as Browser

    CLI->>API: POST /auth/device/authorization
    API-->>CLI: {device_code, user_code, verification_uri}
    CLI->>CLI: Display user_code

    loop Polling
        CLI->>API: POST /auth/device/token
        API-->>CLI: authorization_pending
    end

    Browser->>API: GET /auth/device/activate
    API-->>Browser: Formulário Vault-Tec
    Browser->>API: POST /auth/device/activate {user_code}
    API-->>Browser: Aprovado

    CLI->>API: POST /auth/device/token
    API-->>CLI: {access_token, token_type: "Bearer"}
```

### JWT Structure
```json
{
  "sub": "user@example.com",
  "tier": "pro",
  "entitlements": ["cloud_access", "oracle_view"],
  "exp": 1703654400,
  "iat": 1703650800
}
```

---

## Serviços

| Serviço | Responsabilidade |
|---------|------------------|
| `AuthService` | Autenticação, JWT, Device Flow |
| `APIScanOrchestrator` | Coordena execução de scans |
| `FindingsService` | CRUD de achados, agregações |
| `ResourceAnalyzer` | Análise de recursos AWS |
| `CAService` | Certificados mTLS (Enterprise) |

---

## Middleware Stack

```python
app.add_middleware(CORSMiddleware, ...)
app.add_middleware(RateLimitMiddleware, ...)
app.add_middleware(SecurityHeadersMiddleware, ...)
```

| Middleware | Função |
|------------|--------|
| CORS | Cross-Origin Resource Sharing |
| RateLimit | 100 req/min por IP |
| Security | Headers de segurança |
| Auth | Validação JWT |
