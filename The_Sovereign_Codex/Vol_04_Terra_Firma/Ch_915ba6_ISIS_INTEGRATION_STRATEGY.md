---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_915ba6_ISIS_INTEGRATION_STRATEGY"
original_path: "Project_Documentations/03_Testing/Mocks/isis/ISIS_INTEGRATION_STRATEGY.md"
migration_date: "2026-01-31"
---

# Isis Integration Strategy

> *From 📙 O Território Físico | Source: `Project_Documentations/03_Testing/Mocks/isis/ISIS_INTEGRATION_STRATEGY.md`*

---

# 🦅 Isis Integration Strategy: The Bridge

> *"The mind (Python) must connect to the dream (Go Mock) to learn how to change reality."*

Este documento define a estratégia técnica para integrar o **Guardian Scanner Engine (Python)** com o **Osiris MockSandbox (Go)**.

---

## 🏗️ Architecture: The Bridge

Não podemos reescrever os scanners Python para falar diretamente com o Engine Go inteiros. Devemos interceptar a comunicação na camada `boto3`.

```mermaid
graph TD
    Scanner[Python Scanner] -->|Uses| SessionManager
    SessionManager -->|Check Env| Mode{GUARDIAN_MOCK_MODE?}

    Mode -->|True| Bridge[Boto3 Redirector]
    Mode -->|False| Real[AWS Entpoint]

    Bridge -->|HTTP/JSON| Localhost[localhost:8080]
    Localhost -->|Routes| GoMux[Go HTTP Mux]

    GoMux -->|Route| Engine[Osiris Mock Engine]
    Engine -->|Read| Templates[JSON Templates]
    Engine -->|Uses| State[State Machine]

    Engine -->|Response| Bridge
    Bridge -->|Return| Scanner
```

---

## 🛠️ Components to Implement

### 1. Go Side (The Server)
O CLI Go precisa de um modo "Server" que escute requisições simulando a AWS API.
- **Payload**: Deve aceitar o formato padrão AWS JSON.
- **Routing**: `POST /` (interceptar via `Action` header ou Body).
- **Chaos**: Middleware para injetar falhas aleatórias.

### 2. Python Side (The Client)
O `session_manager.py` deve ser capaz de criar um cliente `boto3` apontando para o localhost.
- **Endpoint URL**: `http://localhost:8080`
- **Region**: `us-east-1` (default mock)
- **Credentials**: `mock_access_key`, `mock_secret_key`

---

## 🧪 Testing Stategy (Shadow Executor)

Para treinar a IA de remediação (Isis), usaremos o modo "Shadow":

1.  **Scenario**: O Mock retorna um Security Group aberrante (Port 0.0.0.0/0 open).
2.  **Detection**: Scanner Python detecta a falha.
3.  **Action**: Remediation Engine propõe `RevokeSecurityGroupIngress`.
4.  **Shadow**:
    - Se `SHADOW_MODE=true`: A ação é enviada ao Mock, mas não "comitada" (apenas simulada).
    - O Mock retorna "Success" se a ação for válida.
5.  **Validation**: A IA recebe o feedback positivo e "aprende" que a ação foi correta.

---

## 📅 Roadmap (Release 06)

1.  **Step 1**: Go HTTP Server basic implementation (fake STS GetCallerIdentity).
2.  **Step 2**: Python `session_manager` redirect logic.
3.  **Step 3**: EC2 `DescribeInstances` flow E2E.
4.  **Step 4**: Full Scanner Suite run via Mock.

*Ir∴ Antigravity*
