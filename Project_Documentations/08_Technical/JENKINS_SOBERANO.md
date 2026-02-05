# Jenkins Soberano - Arquitetura de Automação Autônoma

> **Sprint 53** | Guardian Agent Enterprise v2.6 | Implementado em 02 Fev 2026

## 📋 Visão Geral

O **Jenkins Soberano** é a infraestrutura de CI/CD autônoma do Guardian Agent Enterprise, projetada para sobreviver ao operador humano e manter a continuidade operacional por 40+ anos.

---

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────────────┐
│                      JENKINS SOBERANO v2.6                          │
├─────────────────────────────────────────────────────────────────────┤
│                                                                      │
│   ┌──────────────┐    ┌──────────────┐    ┌──────────────────┐     │
│   │   JENKINS    │◄──►│  MCP BRIDGE  │◄──►│   VERTEX ORACLE  │     │
│   │   MASTER     │    │   (FastAPI)  │    │   (Gemini AI)    │     │
│   │   :8081      │    │    :3002     │    │                  │     │
│   └──────────────┘    └──────────────┘    └──────────────────┘     │
│          │                   │                                      │
│          │                   │                                      │
│          ▼                   ▼                                      │
│   ┌──────────────┐    ┌──────────────┐                             │
│   │  AUTO-HEAL   │    │   FINOPS     │                             │
│   │  CONTROLLER  │    │   ORACLE     │                             │
│   │   (Go)       │    │   (Python)   │                             │
│   └──────────────┘    └──────────────┘                             │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🔧 Componentes Implementados

### 1. Jenkins Master

| Aspecto | Valor |
|---------|-------|
| **Imagem** | `jenkins/jenkins:lts-jdk17` |
| **Base** | Jenkins LTS JDK17 |
| **Porta** | **8082** (HTTP), 50000 (Agent) |
| **Config** | Multibranch Pipeline + Stage View |
| **Acesso** | <http://192.168.1.11:8082> |

**Plugins Instalados:**

- `configuration-as-code` - Configuração declarativa
- `job-dsl` - Jobs como código
- `git`, `workflow-aggregator` - Pipeline
- `matrix-auth` - Segurança Zero Trust
- `prometheus`, `timestamper` - Observabilidade

### 2. MCP Bridge (Jenkins Oracle Connector)

| Aspecto | Valor |
|---------|-------|
| **Imagem** | `guardian-mcp-jenkins:v2.9.0` |
| **Framework** | FastAPI + Uvicorn |
| **Porta** | 3001 |
| **API Docs** | <http://192.168.1.11:3001/docs> |
| **API Coverage** | **100% (64 endpoints)** |

**Endpoints (64 total):**

| Categoria | Qtd | Principais Endpoints |
|-----------|-----|----------------------|
| System | 4 | version, info, whoami, quiet-down |
| Jobs | 16 | list, create, delete, copy, config, build |
| Builds | 9 | info, console, env, tests, stages, stop |
| Queue | 3 | list, item, cancel |
| Nodes | 8 | list, create, enable/disable, config |
| Views | 7 | list, create, delete, config |
| Plugins | 3 | list, info, install |
| Credentials | 7 | list, create, delete, config |
| Folders | 2 | create, is-folder |
| Promotions | 5 | list, create, delete, config |
| Groovy | 1 | execute script |
| Self-Healing | 1 | analyze failure |

> **Ver:** [MCP_JENKINS_API.md](MCP_JENKINS_API.md) para referência completa da API

#### Arquitetura de Comunicação E2E (Ponta a Ponta)

```text
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│                            FLUXO PONTA A PONTA                                           │
├─────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                          │
│  ┌────────────┐   ┌─────────────┐   ┌──────────────┐   ┌──────────────┐   ┌───────────┐│
│  │  USUÁRIO   │──►│ API GATEWAY │──►│   AI AGENT   │──►│  MCP BRIDGE  │──►│  JENKINS  ││
│  │  (Fonte)   │   │   (:8000)   │   │ (Vertex AI)  │   │   (:3000)    │   │  (:8082)  ││
│  └────────────┘   └─────────────┘   └──────────────┘   └──────────────┘   └───────────┘│
│       │                                                                                  │
│       ├── TUI Terminal (Go/Bubbletea)                                                   │
│       ├── Guardian CLI (Python)                                                         │
│       ├── Panopticon Web Dashboard                                                      │
│       └── Telegram Bot (@guardian_agent)                                                │
│                                                                                          │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

**Quem inicia o fluxo?** O **USUÁRIO** através de uma das interfaces:

- **TUI Terminal** - Dashboard interativo em Go
- **Guardian CLI** - Comandos via terminal
- **Panopticon** - Dashboard web
- **Telegram Bot** - Mensagens via Telegram

#### Fluxo Detalhado

| Etapa | Componente | Porta | Ação |
|-------|------------|-------|------|
| 1 | **Usuário** | - | Solicita ação (ex: "rodar testes") |
| 2 | **API Gateway** | :8000 | Recebe request e roteia para AI Agent |
| 3 | **AI Agent** | - | Vertex AI (Gemini) analisa e decide ação |
| 4 | **MCP Bridge** | :3000 | Recebe comando do AI e chama Jenkins |
| 5 | **Jenkins** | :8082 | Executa pipeline/build |

#### Exemplo de Fluxo Completo

```bash
# 1. Usuário (via CLI ou Telegram)
"Execute os testes de integração"

# 2. API Gateway recebe
POST /api/agent/chat
{"message": "Execute os testes de integração"}

# 3. Vertex AI (Gemini) processa e decide
TOOL_CALL: jenkins.trigger_build("guardian-test-pyramid")

# 4. MCP Bridge recebe e aciona Jenkins
curl -X POST http://localhost:3000/job/guardian-test-pyramid/build

# 5. Jenkins executa
Build #N iniciado na branch main
```

#### Código-fonte por Camada

| Camada | Arquivo | Função |
|--------|---------|--------|
| API Gateway | `src/api/main.py` | FastAPI router |
| AI Agent | `src/guardian_agent/ai_agent/models/vertex_oracle.py` | Gemini 2.0 Flash |
| MCP Bridge | `jenkins/core/mcp_bridge/mcp_server.py` | API REST → Jenkins |
| Connector | `jenkins/core/mcp_bridge/connector.py` | python-jenkins |

#### Fluxo de Interação

1. **Vertex Oracle → MCP Bridge (HTTP)**

   ```bash
   # Disparar build
   curl -X POST http://192.168.1.11:3000/job/guardian-test-pyramid/build
   
   # Injetar Groovy (auto-healing)
   curl -X POST http://192.168.1.11:3000/groovy \
     -H "Content-Type: application/json" \
     -d '{"script": "println Jenkins.instance.systemMessage"}'
   ```

2. **MCP Bridge → Jenkins (python-jenkins)**

   ```python
   # connector.py - JenkinsOracleBridge
   class JenkinsOracleBridge:
       def __init__(self):
           self.url = os.getenv("JENKINS_URL", "http://localhost:8082")
           self.user = os.getenv("JENKINS_USER", "admin")
           self.token = os.getenv("JENKINS_TOKEN", "")
       
       def trigger_build(self, job_name):
           return self.server.build_job(job_name)
       
       def inject_groovy(self, script):
           # Injeta Groovy no Script Console para auto-healing
           return self.server.run_script(script)
   ```

3. **Auto-Healing (Função Especial)**

   ```python
   def self_heal_pipeline(self, job_name):
       # 1. Obtém log da falha
       log = self.get_build_log(job_name)
       
       # 2. Oracle analisa o erro
       # 3. Gera script Groovy de correção
       healing_script = self._get_default_healing_script()
       
       # 4. Injeta no Jenkins via Script Console
       return self.inject_groovy(healing_script)
   ```

#### Código-fonte

| Arquivo | Função |
|---------|--------|
| `jenkins/core/mcp_bridge/mcp_server.py` | API FastAPI (endpoints REST) |
| `jenkins/core/mcp_bridge/connector.py` | JenkinsOracleBridge (python-jenkins) |

### 3. FinOps Oracle

| Arquivo | Função |
|---------|--------|
| `risk_engine.py` | Cálculo de Revenue at Risk (RaR) |
| `disaster_simulator.py` | Simulação de impacto de falhas |
| `weekly_report.py` | Relatório semanal + Telegram |

### 4. TUI Antigravity

Dashboard interativo em Go/Bubbletea para operação do Herdeiro.

---

## 🔄 Self-Healing Loop & Antigravity Integration

> **Sprint 47** | Issue [#455](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/455) | Implementado em 03 Fev 2026

### Arquitetura Closed-Loop

```text
┌─────────────────────────────────────────────────────────────────────────────┐
│                        SELF-HEALING LOOP v2.7                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│   ┌─────────────┐    ┌──────────────────┐    ┌──────────────────┐           │
│   │   JENKINS   │───►│  FAILURE WEBHOOK │───►│  ANTIGRAVITY IDE │           │
│   │   FAILURE   │    │  (HTTP/Telegram) │    │  (Gemini + Tools)│           │
│   └─────────────┘    └──────────────────┘    └──────────────────┘           │
│                                                      │                       │
│                                                      ▼                       │
│   ┌─────────────┐    ┌──────────────────┐    ┌──────────────────┐           │
│   │   REBUILD   │◄───│   GIT FIX        │◄───│  VERTEX ORACLE   │           │
│   │   PIPELINE  │    │   (Auto-commit)  │    │  (Gemini 2.0)    │           │
│   └─────────────┘    └──────────────────┘    └──────────────────┘           │
│         │                                                                    │
│         └───────────────────────────────────────────────────────────────────►│
│                              (loop until SUCCESS or max 5 retries)           │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Canais de Integração

| Canal | Endpoint | Arquivo | Uso |
|-------|----------|---------|-----|
| **Telegram Bot** | `/heal [job]` | `src/telegram_bot/soc_handlers.py` | Comando manual |
| **MCP Protocol** | `POST /antigravity/analyze` | `jenkins/core/mcp_bridge/mcp_server.py` | IDE Integration |
| **HTTP Webhook** | `POST /webhook/jenkins/failure` | `jenkins/core/antigravity_webhook_server.py` | Jenkins Hook |
| **WebSocket** | `WS /ws/antigravity` | `jenkins/core/antigravity_webhook_server.py` | Real-time |

### Componentes Core

| Módulo | Arquivo | Função |
|--------|---------|--------|
| **Healing Loop** | `jenkins/core/healing_loop.py` | Orquestrador (max 5 retries) |
| **Vertex Oracle** | `jenkins/core/vertex_healing_oracle.py` | Gemini 2.0 Flash + prompts |
| **Git Remediator** | `jenkins/core/git_remediator.py` | Apply fix + commit + push |
| **Auto Healer** | `jenkins/core/auto_healer.py` | KNOWN_ISSUES + monitor |

### Exemplo de Uso: Telegram Bot `/heal`

```bash
# Via Telegram (@aws_villeneuve_bot)
/heal                        # Heal E2E pipeline (default)
/heal guardian-api-scan      # Heal specific job

# Resposta do bot:
🔧 Self-Healing Initiated
📋 Job: guardian-e2e-flow/job/main
🤖 Mode: Antigravity + Vertex AI
⏳ Analyzing failure...

✅ Self-Healing Complete
📊 Status: SUCCESS
🔄 Attempts: 2
⏱️ Duration: 45.3s
📍 Root Cause: Missing import statement
🔧 Commit: a1b2c3d4
```

### Exemplo de Uso: MCP API

```bash
# Análise com contexto completo
curl -X POST http://192.168.1.11:3001/antigravity/analyze \
  -H "Content-Type: application/json" \
  -d '{"job_name": "guardian-e2e-flow/job/main"}'

# Resposta MCP Tool Format
{
  "status": "analyzed",
  "job_name": "guardian-e2e-flow/job/main",
  "analysis": {
    "root_cause": "TypeError: NoneType has no attribute 'get'",
    "suggested_fix": "Add null check before accessing dictionary",
    "file_path": "src/guardian_agent/api/routes.py",
    "confidence": 0.92,
    "severity": "MEDIUM",
    "auto_fix_allowed": true
  },
  "mcp_tool_response": {
    "type": "healing_suggestion",
    "action": "apply_fix",
    "file": "src/guardian_agent/api/routes.py",
    "confidence": 0.92
  }
}
```

### Variáveis de Ambiente

| Variável | Valor | Descrição |
|----------|-------|-----------|
| `GEMINI_API_KEY` | `AIza...` | API Key do Vertex AI |
| `JENKINS_URL` | `http://192.168.1.11:8082` | URL do Jenkins Master |
| `JENKINS_USER` | `villeneuve` | Usuário Jenkins |
| `AUTO_HEALING_ENABLED` | `true/false` | Ativa healing automático |

---

## 📋 Pipelines Implementados

### Multibranch Pipeline Principal

| Pipeline | Arquivo | Trigger | Stage View |
|----------|---------|---------|------------|
| **Guardian Test Pyramid** | `Jenkinsfile.test-pyramid` | Push/Manual | ✅ Ativo |

**Estágios do Test Pyramid:**

```
┌─────────────┬────────────┬─────────────────┬────────────────┐
│ Checkout    │ Setup      │ Pre-Flight      │ Test Pyramid   │
│ SCM         │ Environment│ Check           │ (Paralelo)     │
└─────────────┴────────────┴─────────────────┴────────────────┘
                                                    │
        ┌───────────────────────────────────────────┼───────────────────────────────────────────┐
        ▼                                           ▼                                           ▼
┌───────────────────┐                    ┌───────────────────┐                    ┌───────────────────┐
│ Unit Tests        │                    │ Integration Tests │                    │ E2E Tests         │
│ - guardian_agent  │                    │ - API Gateway     │                    │ - API Flows       │
│ - Scanners        │                    │ - Scanners        │                    │ - CLI Flows       │
│ - SOC             │                    │ - SOC             │                    │ - SOC             │
│ - CLI Go          │                    │ - Remediation     │                    │                   │
└───────────────────┘                    └───────────────────┘                    └───────────────────┘
        │                                           │                                           │
        └───────────────────────────────────────────┼───────────────────────────────────────────┘
                                                    ▼
                              ┌─────────────────────┬─────────────────────┐
                              │ Security Tests      │ Coverage Reports    │
                              │                     │ - Merge Coverage    │
                              │                     │ - Generate Reports  │
                              └─────────────────────┴─────────────────────┘
```

### Pipelines Auxiliares

| Pipeline | Arquivo | Trigger | Função |
|----------|---------|---------|--------|
| **SemVer Release** | `Jenkinsfile.semver` | Manual | Bump de versão + deploy |
| **Auto-Healing** | `Jenkinsfile.autohealing` | Cron (5 min) | Health check + restart |
| **Full Deploy** | `Jenkinsfile.deploy` | Manual | Deploy multi-ambiente |

---

## 🔐 Segurança

### Autenticação

- **Jenkins**: Usuário local `admin` com senha no JCasC
- **MCP Bridge**: API Token gerado via Script Console

### SSH Keys para Slaves

```bash
# Chave gerada em:
~/.jenkins-keys/jenkins_slave_key
~/.jenkins-keys/jenkins_slave_key.pub
```

---

## 🖥️ Deployment

### Containers no Host 192.168.1.11

```bash
# Status atual
podman ps --format 'table {{.Names}}\t{{.Ports}}'

guardian-jenkins-master   0.0.0.0:8081->8080/tcp, 0.0.0.0:50000->50000/tcp
guardian-mcp-bridge       0.0.0.0:3002->3000/tcp
```

### Comandos de Gestão

```bash
# Verificar logs do Jenkins
podman logs guardian-jenkins-master

# Restart do MCP
podman restart guardian-mcp-bridge

# Testar conectividade
curl http://192.168.1.11:3002/health
curl http://192.168.1.11:3002/jobs
```

---

## 📁 Estrutura de Arquivos

```
jenkins/
├── core/
│   ├── auto_healing/
│   │   ├── Dockerfile          # Go controller
│   │   └── main.go             # Self-healing logic
│   ├── finops/
│   │   ├── risk_engine.py      # Revenue at Risk
│   │   ├── disaster_simulator.py
│   │   └── weekly_report.py    # Telegram integration
│   ├── mcp_bridge/
│   │   ├── Dockerfile          # FastAPI container
│   │   ├── connector.py        # Jenkins API client
│   │   └── mcp_server.py       # REST API
│   ├── quantum/
│   │   ├── quantum_shield.hpp  # LibOQS wrapper
│   │   └── oracle_handshake.py # Kyber768 handshake
│   └── tui/
│       └── main.go             # Bubbletea dashboard
├── infra/
│   ├── k3s/                    # Kubernetes manifests
│   └── master/
│       ├── Dockerfile.master   # Jenkins image
│       ├── casc_config.yaml    # JCasC configuration
│       └── plugins.txt         # Plugin list
├── pipelines/
│   ├── Jenkinsfile.semver      # Version bumping
│   ├── Jenkinsfile.sentinel    # C++ build
│   ├── Jenkinsfile.finops      # Weekly reports
│   ├── Jenkinsfile.autohealing # Health checks
│   └── Jenkinsfile.deploy      # Full stack deploy
├── succession/
│   ├── mint_heir_identity.sh   # SSH key minting
│   ├── heir_handshake.py       # Trust verification
│   └── MANUAL_OPERADOR_SOBERANO.md
├── jenkins-mcp-compose.yaml    # Docker Compose
└── deploy_jenkins_mcp.sh       # Deploy script
```

---

## � Checklist de Conectividade OSI/ISO

Antes de executar pipelines, verificar todas as camadas de rede:

### Comandos de Verificação

```bash
# CAMADA 1/2 - Physical/Link
ping -c 2 192.168.1.11

# CAMADA 3 - Network (IP routing)
ip route get 192.168.1.11

# CAMADA 4 - Transport (TCP ports)
for port in 22 3000 3002 8000 8100 27017 6379; do
  nc -zv -w2 192.168.1.11 $port 2>&1 | head -1
done

# CAMADA 5-7 - Application (HTTP services)
curl -s -o /dev/null -w "%{http_code}" http://192.168.1.11:3002/health
curl -s -o /dev/null -w "%{http_code}" http://192.168.1.11:8000/health
```

### Matriz de Verificação

| Camada | Teste | Comando | Resultado Esperado |
|--------|-------|---------|-------------------|
| L1/L2 | Ping | `ping 192.168.1.11` | 0% packet loss |
| L3 | Routing | `ip route get 192.168.1.11` | Rota direta |
| L4 | SSH | `nc -zv 192.168.1.11 22` | succeeded |
| L4 | MCP Bridge | `nc -zv 192.168.1.11 3002` | succeeded |
| L4 | API Gateway | `nc -zv 192.168.1.11 8000` | succeeded |
| L4 | MongoDB | `nc -zv 192.168.1.11 27017` | succeeded |
| L4 | Redis | `nc -zv 192.168.1.11 6379` | succeeded |
| L5-7 | Jenkins MCP | `curl .../3002/health` | HTTP 200 |
| L5-7 | API Gateway | `curl .../8000/health` | HTTP 200 |

### Verificação de Containers

```bash
ssh 192.168.1.11 "podman ps --format '{{.Names}}: {{.State}}' | sort"
```

**Containers Obrigatórios:**

- `guardian-jenkins-master` - Jenkins CI
- `guardian-mcp-bridge` - API connector
- `guardian-sovereign-mongodb` - Database
- `guardian-sovereign-api-gateway` - REST API
- `guardian-sovereign-redis` - Cache

### Troubleshooting Comum

| Problema | Causa | Solução |
|----------|-------|---------|
| MongoDB offline | Disk full / Crash | `podman restart guardian-sovereign-mongodb` |
| API Gateway 000 | MongoDB unavailable | Restart API após MongoDB |
| L4 port failed | Firewall | `firewall-cmd --add-port=PORT/tcp` |
| Ping timeout | Rede física | Verificar cabos/switch |

---

## �🔗 Referências

- [MCP Bridge API](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/mcp_bridge/mcp_server.py)
- [JCasC Config](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/infra/master/casc_config.yaml)
- [FinOps Engine](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/finops/risk_engine.py)
- [Manual do Herdeiro](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/succession/MANUAL_OPERADOR_SOBERANO.md)

---

## 📅 Histórico de Implementação

| Data | Versão | Alteração |
|------|--------|-----------|
| 03 Fev 2026 | v2.8.0 | **Self-Healing Loop** - Closed-loop AI remediation (#455) |
| 03 Fev 2026 | v2.8.0 | **Antigravity Integration** - Telegram `/heal`, MCP `/antigravity/analyze` |
| 03 Fev 2026 | v2.8.0 | **Telegram Bot** @aws_villeneuve_bot ativo com SOC handlers |
| 03 Fev 2026 | v2.8.0 | **Webhook Server** - WebSocket real-time notifications |
| 02 Fev 2026 | v2.7.0 | **Multibranch Pipeline** guardian-test-pyramid operacional |
| 02 Fev 2026 | v2.7.0 | **Stage View** com execução paralela do Test Pyramid |
| 02 Fev 2026 | v2.7.0 | Build #1 SUCCESS - 14 estágios completados |
| 02 Fev 2026 | v2.7.0 | Migração para porta **8082** |
| 02 Fev 2026 | v2.7.0 | GitHub PAT credential configurado |
| 02 Fev 2026 | v2.7.0 | Slave node 'podman' conectado via WebSocket |
| 02 Fev 2026 | v2.6.0 | Implementação completa Sprint 53 |
| 02 Fev 2026 | v2.6.0 | Jenkins Master + MCP Bridge operacionais |

---

**Guardian Agent Enterprise** | Sovereign Codex v5.3 | "O organismo sobrevive ao homem"
