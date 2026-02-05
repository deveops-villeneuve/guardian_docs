---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_2c77f6_README"
original_path: "Project_Documentations/03_Testing/Mocks/isis/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `Project_Documentations/03_Testing/Mocks/isis/README.md`*

---

# 🏛️ Isis - Python-Go Bridge

> *"The Intelligence that connects two worlds."*

**Tipo**: Session Redirection Bridge
**Código Python**: `src/guardian_agent/utils/session_manager.py`
**Código Go**: `src/guardian_cli_go/cmd/guardian-cli/mock_server_cmd.go`
**Dependência**: [AI_WORK_GUIDE_MOCKS.md](../AI_WORK_GUIDE_MOCKS.md)

---

## 📊 Visão Geral

Isis é a **ponte** que conecta os Python Scanners ao Go MockSandbox. Ela redireciona chamadas `boto3` para o mock server local.

---

## 🏗️ Arquitetura

```
Python Scanner                      Go MockSandbox
     │                                    │
     ▼                                    │
SessionManager ──── HTTP ────────────►  MockServer (8080)
     │                                    │
GUARDIAN_MOCK_MODE=true               Osiris Engine
```

---

## 🔧 Componentes

### 1. Python Side: SessionManager

**Arquivo**: `src/guardian_agent/utils/session_manager.py`

```python
class SessionManager:
    def __init__(self, region="us-east-1"):
        self.mock_mode = os.getenv("GUARDIAN_MOCK_MODE", "false").lower() == "true"

    def get_client(self, service_name):
        if self.mock_mode:
            port = os.getenv("GUARDIAN_MOCK_PORT", "8080")
            endpoint_url = f"http://localhost:{port}"
            return session.client(service_name, endpoint_url=endpoint_url)
        return session.client(service_name)
```

### 2. Go Side: MockServer

**Arquivo**: `src/guardian_cli_go/cmd/guardian-cli/mock_server_cmd.go`

```go
func startMockServer(port int, chaosConfigPath string) {
    http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
        handleAWSRequest(w, r, engine, chaosEngine)
    })
    server.ListenAndServe()
}
```

---

## 🔌 Environment Variables

| Variável | Descrição | Default |
|----------|-----------|---------|
| `GUARDIAN_MOCK_MODE` | Ativar redirecionamento | `false` |
| `GUARDIAN_MOCK_PORT` | Porta do mock server | `8080` |
| `GUARDIAN_SHADOW_MODE` | Shadow execution | `false` |

---

## 📄 Documentos

| Arquivo | Descrição |
|---------|-----------|
| [ISIS_INTEGRATION_STRATEGY.md](./ISIS_INTEGRATION_STRATEGY.md) | Estratégia de integração |

---

## 🚀 Como Usar

### 1. Iniciar Mock Server (Go)

```bash
cd src/guardian_cli_go
./guardian-cli mock-server --port 8085
```

### 2. Ativar Mock Mode (Python)

```bash
export GUARDIAN_MOCK_MODE=true
export GUARDIAN_MOCK_PORT=8085
python -c "from guardian_agent.utils.session_manager import SessionManager; sm = SessionManager(); print(sm.is_mock_mode())"
# Output: True
```

### 3. Rodar Testes de Integração

```bash
pytest tests/integration/test_isis_bridge.py -v
```

---

## 🧪 Testes

| Arquivo | Descrição |
|---------|-----------|
| `tests/integration/test_isis_bridge.py` | Conectividade Python↔Go |
| `tests/integration/test_shadow_mode.py` | Shadow executor |
| `tests/integration/test_chaos_engineering.py` | Chaos injection |

---

## ⚠️ Limitações Conhecidas

1. **XML vs JSON**: Mock server retorna JSON, mas alguns serviços AWS (EC2, S3) esperam XML
2. **Parsing Errors**: `boto3` pode falhar ao parsear respostas para serviços XML-based
3. **Workaround**: Usar serviços JSON-based (Lambda, DynamoDB) para testes

---

## 📈 Métricas

| Métrica | Valor |
|---------|-------|
| LOC SessionManager | ~80 |
| LOC MockServer | ~100 |
| Testes Integration | 10+ |
| Services Testados | Lambda, DynamoDB, IAM |

---

## 🔗 Referências Cruzadas (Testes que usam Isis)

| Pasta de Testes | Tipo | Descrição |
|-----------------|------|-----------|
| `00_unit/guardian_agent/` | Unit | SessionManager tests |
| [01_integration/](../../01_integration/) | Integration | Bridge tests |
| [05_stress/](../../05_stress/) | Stress | Chaos + Bridge |

### Testes Específicos

| Arquivo de Teste | Localização |
|------------------|-------------|
| `test_isis_bridge.py` | `tests/integration/` |
| `test_shadow_mode.py` | `tests/integration/` |
| `test_chaos_engineering.py` | `tests/integration/` |

---

> Última atualização: December 28, 2025
