---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_fbe33b_TESTING_STRUCTURE"
original_path: "src/guardian_agent/ai_agent/TESTING_STRUCTURE.md"
migration_date: "2026-01-31"
---

# Testing Structure

> *From 🧪 Arsenal de Testes | Source: `src/guardian_agent/ai_agent/TESTING_STRUCTURE.md`*

---

# Estrutura e Natureza dos Testes - AI Agent

Este documento descreve a organização, natureza e padrões de testes adotados no módulo `guardian_agent/ai_agent`.

## 1. Visão Geral da Estrutura

Adotamos uma estratégia de **co-localização** de testes unitários. Cada submódulo principal possui seu próprio diretório `unit_tests/` dedicado.

```
src/guardian_agent/ai_agent/
├── conftest.py                     # Configurações globais e Safeguards (AVX)
├── models/
│   ├── anomaly/                    # Pacote Refatorado
│   │   ├── detector.py             # Código Fonte Principal
│   │   ├── ml_models.py
│   │   └── ...
│   └── unit_tests/                 # Testes Unitários Co-localizados
│       ├── ATDD.md                 # Especificações "Given-When-Then"
│       ├── test_anomaly_detector.py
│       └── ...
├── workers/
│   ├── ml_background_workers.py
│   └── unit_tests/
│       ├── ATDD.md
│       └── test_ml_background_workers.py
└── auto_remediation/
    ├── auto_remediation_engine.py
    └── unit_tests/
        ├── ATDD.md
        └── test_auto_remediation_engine.py
```

## 2. Componentes de Teste

### 2.1. `conftest.py` (AVX Safeguard)

**Natureza:** Infraestrutura e Configuração de Teste.

* **Função Crítica:** Implementa um mecanismo de "Probe" (`probe_library`) que verifica proativamente se a CPU suporta instruções AVX antes de carregar bibliotecas pesadas como `tensorflow` ou `numpy`.
* **Comportamento:** Se o hardware for incompatível (ex: CPUs legadas em CI), os testes dependentes são automaticamente marcados como `SKIPPED`, prevenindo falhas `SIGILL` (Illegal Instruction) e crashes silenciosos.

### 2.2. Diretórios `unit_tests/`

**Natureza:** Testes Unitários Isolados.

* **Escopo:** Validam a lógica de negócio interna de classes e funções.
* **Dependências:** Utilizam `unittest.mock` e `pytest.fixture` para isolar recursos externos (Banco de dados, AWS APIs, etc.). Não realizam chamadas de rede reais.

### 2.3. Especificações ATDD (`ATDD.md`)

**Natureza:** Documentação Viva de Requisitos.

* **Padrão:** Segue o formato "Given-When-Then" para descrever cada cenário de teste.
* **Rastreabilidade:** Cada cenário no arquivo `ATDD.md` possui um ID único (ex: `PRED-001`).
* **Vínculo no Código:** Os métodos de teste Python são decorados com `@pytest.mark.atdd("ID")`, criando um link direto entre o código e a especificação funcional.

## 3. Padrões de Implementação

Todos os testes seguem as regras definidas em `.cursorrules`:

1. **Isolated:** Nenhum teste deve depender do estado deixado por outro.
2. **Mocked:** Dependências de I/O são sempre mockadas.
3. **Documented:** Uso obrigatório de Docstrings e marcadores ATDD.
4. **Typed:** Uso de Type Hints em fixtures e helpers.

## 4. Testes de Integração e E2E (Nível de Projeto)

Embora os testes unitários da IA residam em `src/.../unit_tests/`, outros tipos de testes seguem a estrutura padrão do projeto:

* **Integração:** `tests/integration/` (Com seu próprio `ATDD.md`)
* **End-to-End:** `tests/e2e/` (Com seu próprio `ATDD.md`)
