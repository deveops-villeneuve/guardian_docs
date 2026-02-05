---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_d0d811_DUAL_PATH_ARCHITECTURE"
original_path: "Project_Documentations/03_Testing/DUAL_PATH_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Dual Path Architecture

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/DUAL_PATH_ARCHITECTURE.md`*

---

# 🔄 Dual-Path Architecture: Horus (Real) vs ISIS (Mock)

> **A Dualidade de Testes do Guardian Agent Enterprise**

O projeto implementa um sistema de testes dual-path que espelha a arquitetura de schemas:

- **Horus Protocol** → Testes com AWS real
- **ISIS Mirror World** → Testes com dados mockados

---

## 🔺 Conexão com Tríade e Schemas

```
        12_Schema_Horus_Protocol (21,744 schemas)
                    │
                    │ mirror
                    ▼
        16_Mockups_ISIS (21,744 mocks)
                    │
    ┌───────────────┴───────────────┐
    │                               │
    ▼                               ▼
┌───────────┐                 ┌───────────┐
│  HORUS    │                 │   ISIS    │
│  (Real)   │                 │  (Mock)   │
├───────────┤                 ├───────────┤
│ Real AWS  │                 │ Moto/Mock │
│ Real DB   │                 │ Fake DB   │
│ 21K types │                 │ 21K types │
└───────────┘                 └───────────┘
```

---

## 📋 Comparação dos Modos

| Aspecto | 🔵 Horus (Real) | 🟣 ISIS (Mock) |
|---------|-----------------|----------------|
| **Comando** | `GUARDIAN_TEST_MODE=real` | `GUARDIAN_TEST_MODE=mock` |
| **AWS** | Chamadas reais | Moto mocks |
| **MongoDB** | Real (192.168.x) | MagicMock |
| **Redis** | Real (192.168.x) | FakeRedis |
| **Schemas** | 21,744 botocore | 21,744 ISIS mocks |
| **Velocidade** | Lento (network I/O) | Rápido (in-memory) |
| **Custo** | Pode gerar custos | Zero custo |
| **Uso** | Integration, E2E | Unit, Isolated |

---

## 🎯 Quando Usar Cada Modo

### 🟣 ISIS (Mock) - Default

```bash
# Testes unitários (default)
pytest tests/unit/

# Testes isolados
pytest tests/ -m isolated

# CI/CD pipeline
pytest tests/ --ignore=tests/e2e
```

**Usa quando:**

- Desenvolvimento local
- Testes unitários
- CI/CD sem infra
- Validação de lógica

### 🔵 Horus (Real)

```bash
# Ativar modo real
export GUARDIAN_TEST_MODE=real

# Integration com infra real
pytest tests/integration/

# E2E completo
pytest tests/e2e/
```

**Usa quando:**

- Validação pré-deploy
- Testes de integração
- Verificação de conectividade
- Smoke tests em staging

---

## 🔧 Implementação no conftest.py

### Dual-Path Switch

```python
# tests/conftest.py
@pytest.fixture(autouse=True)
def isolate_external_dependencies(request):
    test_mode = os.getenv("GUARDIAN_TEST_MODE", "mock").lower()

    if test_mode == "real":
        # Path B: Horus (The Real World)
        yield
        return

    # Path A: ISIS (The Matrix)
    with mock_aws():
        with patch("pymongo.MongoClient") as mock_mongo:
            with patch("redis.Redis") as mock_redis:
                yield
```

### Network Guard (Anti-Hang)

```python
def _guarded_connect(original_connect):
    def wrapper(self, address):
        test_mode = os.getenv("GUARDIAN_TEST_MODE", "mock")

        if test_mode == "real":
            return original_connect(self, address)  # Horus: Allow

        if host in ALLOWED_HOSTS:
            return original_connect(self, address)  # ISIS: Local only

        raise ConnectionRefusedError("🚫 Network blocked in mock mode")
    return wrapper
```

---

## 📊 Cobertura por Modo

| Camada | ISIS (Mock) | Horus (Real) |
|--------|-------------|--------------|
| **Unit** | ✅ 2,725 tests | ❌ N/A |
| **Integration** | ⚠️ Limitado | ✅ 484 tests |
| **E2E** | ❌ N/A | ✅ 28 tests |
| **Performance** | ⚠️ Simulado | ✅ 25 tests |
| **Security** | ⚠️ Parcial | ✅ 29 tests |

---

## 🔗 Conexões com Protocolos

| Protocolo | Pilar | Relação com Testes |
|-----------|-------|-------------------|
| **Horus** | 12_Schema_Horus_Protocol | Schemas para validação real |
| **ISIS** | 16_Mockups_ISIS | Mocks para testes isolados |

### Links Diretos

- `12_Schema_Horus_Protocol` - 21,744 schemas
- `16_Mockups_ISIS` - 21,744 mocks
- [FIXTURES_ARCHITECTURE.md](./00_unit/FIXTURES_ARCHITECTURE.md) - Fixtures

---

## ✅ Regras da Dualidade

1. **ISIS é default** → Seguro, rápido, sem custos
2. **Horus requer opt-in** → `GUARDIAN_TEST_MODE=real`
3. **Schemas espelhados** → 21,744 em cada
4. **Paridade bit-for-bit** → ISIS espelha Horus

---

*Atualizado: 2026-01-02 | Release 06 | Tríade: ROOT↔FFM↔Testing*
