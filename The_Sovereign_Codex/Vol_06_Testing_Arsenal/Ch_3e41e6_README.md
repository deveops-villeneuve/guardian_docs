---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_3e41e6_README"
original_path: "Project_Documentations/03_Testing/00_unit/src/api/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/src/api/README.md`*

---

# 🌐 API Gateway - Unit Tests

> Caminho do Código: `tests/unit/src/api/`

## 📊 Visão Geral

O módulo `api` é o API Gateway FastAPI, contendo:

- **Routes**: Endpoints REST
- **Services**: Lógica de negócio
- **Middleware**: Auth, Logging, Error handling

---

## 📂 Estrutura de Testes

```
tests/unit/src/api/
├── routes/                   # Testes de Endpoints
│   └── __pycache__/
├── services/                 # Testes de Serviços
│   └── __pycache__/
└── middleware/               # Testes de Middleware
    └── __pycache__/
```

---

## 📋 Arquivos de Teste

### Routes (`routes/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_scans.py` | Endpoints de scan |
| `test_findings.py` | Endpoints de findings |
| `test_health.py` | Health check |
| `test_auth.py` | Autenticação |
| `test_users.py` | Gerenciamento de usuários |

### Services (`services/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_scan_service.py` | Lógica de scan |
| `test_finding_service.py` | Processamento de findings |
| `test_report_service.py` | Geração de relatórios |
| `test_cache_service.py` | Caching Redis |

### Middleware (`middleware/`)

| Arquivo | Descrição |
|---------|-----------|
| `test_auth_middleware.py` | JWT validation |
| `test_logging_middleware.py` | Request logging |

---

## 🧪 Executar Testes

```bash
# Todos os testes da API
pytest tests/unit/src/api/ -v

# Apenas routes
pytest tests/unit/src/api/routes/ -v

# Com cobertura
pytest tests/unit/src/api/ --cov=src/api --cov-report=html
```

---

## 📈 Métricas

- **Total de Testes**: 33+
- **Cobertura Atual**: ~70%
- **Target**: 80%

---

> Ver também: [routes/](./routes/) | [services/](./services/) | [middleware/](./middleware/)
