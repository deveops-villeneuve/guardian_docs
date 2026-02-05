---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_e7e472_BACKEND_SERVICES"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/api/BACKEND_SERVICES.md"
migration_date: "2026-01-31"
---

# Backend Services

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/api/BACKEND_SERVICES.md`*

---

# ⚙️ Backend Services - Guardian Agent

> Serviços e Componentes do Backend

## Arquitetura de Serviços

```
┌─────────────────────────────────────────────────────────────────┐
│                        FASTAPI GATEWAY                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌─────────────┐   ┌─────────────┐   ┌─────────────┐          │
│   │ AuthService │   │ ScanOrch.   │   │FindingsSvc  │          │
│   └──────┬──────┘   └──────┬──────┘   └──────┬──────┘          │
│          │                 │                 │                   │
│   ┌──────▼──────┐   ┌──────▼──────┐   ┌──────▼──────┐          │
│   │   Redis     │   │  Scanners   │   │  MongoDB    │          │
│   │  (Sessions) │   │  (AWS SDK)  │   │ (Findings)  │          │
│   └─────────────┘   └─────────────┘   └─────────────┘          │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Serviços Core

### AuthService (`services/auth_service.py`)

| Método | Descrição |
|--------|-----------|
| `authenticate(email)` | Valida email e retorna JWT |
| `create_device_code()` | Gera device_code + user_code |
| `poll_device_token(device_code)` | Verifica status de autorização |
| `approve_device(user_code)` | Aprova código do dispositivo |
| `verify_token(token)` | Valida JWT e retorna claims |
| `sign_certificate(csr)` | Assina CSR para mTLS (Enterprise) |

### APIScanOrchestrator (`services/scan_orchestrator.py`)

| Método | Descrição |
|--------|-----------|
| `start_scan(request)` | Inicia varredura assíncrona |
| `get_status(job_id)` | Retorna progresso do scan |
| `cancel_scan(job_id)` | Cancela scan em andamento |
| `get_logs(job_id)` | Retorna logs de execução |

### FindingsService (`services/findings_service.py`)

| Método | Descrição |
|--------|-----------|
| `get_findings(filters, limit, offset)` | Lista findings paginado |
| `get_finding_by_id(finding_id)` | Detalhes de um finding |
| `get_findings_summary(filters)` | Contagens agregadas |
| `get_findings_summary_by_severity(filters)` | Agregação por severidade |
| `get_findings_summary_by_service(filters)` | Agregação por serviço |
| `save_findings(job_id, findings)` | Persiste findings do scan |

### ResourceAnalyzer (`services/resource_analyzer.py`)

| Método | Descrição |
|--------|-----------|
| `analyze_resource(resource)` | Analisa segurança do recurso |
| `get_resource_inventory()` | Lista recursos descobertos |
| `get_resource_details(resource_id)` | Detalhes com metadados |

### CAService (`services/ca_service.py`)

| Método | Descrição |
|--------|-----------|
| `sign_csr(csr_pem, user_info)` | Assina CSR com CA interna |
| `verify_certificate(cert)` | Valida certificado mTLS |
| `revoke_certificate(serial)` | Revoga certificado |

---

## Scanners Core

```
src/guardian_agent/scanner/
├── compute/
│   ├── ec2_scanner.py
│   ├── lambda_scanner.py
│   └── ecs_scanner.py
├── storage/
│   ├── s3_scanner.py
│   ├── ebs_scanner.py
│   └── efs_scanner.py
├── identity/
│   ├── iam_scanner.py
│   └── organizations_scanner.py
├── security/
│   ├── kms_scanner.py
│   ├── secretsmanager_scanner.py
│   └── guardduty_scanner.py
├── database/
│   ├── rds_scanner.py
│   └── dynamodb_scanner.py
└── network/
    ├── vpc_scanner.py
    └── cloudfront_scanner.py
```

### Base Scanner Interface
```python
class BaseScanner(ABC):
    @abstractmethod
    async def scan(self, config: ScanConfig) -> ScanResult:
        pass

    @abstractmethod
    async def get_resources(self) -> list[Resource]:
        pass

    @abstractmethod
    def evaluate_compliance(self, resource: Resource) -> ComplianceResult:
        pass
```

---

## AI Agent Models

```
src/guardian_agent/ai_agent/models/
├── anomaly_detector.py         # Detecção de anomalias
├── baseline_models.py          # Modelos de baseline
├── predictive_compliance.py    # Previsão de compliance
├── intelligent_correlator.py   # Correlação de findings
├── advanced_correlation.py     # Correlações avançadas
└── ai_enhanced_compliance.py   # Compliance com IA
```

### AnomalyDetector
- Detecta desvios de baseline
- Usa Isolation Forest + LSTM
- Threshold configurável por serviço

### IntelligentCorrelator
- Correlaciona findings entre serviços
- Identifica padrões de ataque
- Gera recomendações contextuais

---

## Background Tasks

| Task | Frequência | Função |
|------|------------|--------|
| `scan_executor` | On-demand | Executa scans |
| `findings_aggregator` | 5 min | Agrega métricas |
| `compliance_calculator` | 1 hora | Recalcula scores |
| `cleanup_old_scans` | Diário | Remove scans antigos |

---

## Configuração

### Environment Variables
```bash
# MongoDB
MONGODB_URI=mongodb://192.168.1.48:27017
MONGODB_DATABASE=guardian_prod

# Redis
REDIS_URL=redis://192.168.1.48:6379

# JWT
JWT_SECRET_KEY=<secret>
JWT_ALGORITHM=HS256
JWT_EXPIRE_MINUTES=60

# AWS
AWS_DEFAULT_REGION=us-east-1
AWS_ACCESS_KEY_ID=<key>
AWS_SECRET_ACCESS_KEY=<secret>

# API
API_HOST=0.0.0.0
API_PORT=8000
API_WORKERS=4
```
