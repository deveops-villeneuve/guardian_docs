# MCP Bridge - Jenkins Oracle Connector

> **Sprint 53** | Guardian Agent Enterprise v2.12 | Atualizado em 04 Fev 2026

## 📋 Visão Geral

O **MCP Bridge** é a ponte de comunicação entre o **Vertex Oracle** (Gemini AI), o **Jenkins Master**, e o **Telegram Bot**, permitindo que a IA injete scripts Groovy, dispare builds, monitore a infraestrutura de CI/CD e notifique via Telegram de forma autônoma.

---

## 🏗️ Arquitetura

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│  Vertex Oracle  │◄──►│    MCP Bridge   │◄──►│  Jenkins Master │
│   (Gemini AI)   │    │    FastAPI      │    │    JCasC        │
│                 │    │    :3001        │    │    :8082        │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                      │                      │
         ▼                      ▼                      ▼
   Decisões de           Telegram Bot            python-jenkins
   Auto-Healing          (container v4.7)        API Calls
```

---

## 🔌 API Endpoints

### Core Jenkins Endpoints

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| `GET` | `/health` | Health check com status Jenkins |
| `GET` | `/jobs` | Lista todos os jobs |
| `GET` | `/job/{name}` | Detalhes de um job |
| `POST` | `/job/{name}/build` | Dispara build |
| `POST` | `/groovy` | Injeta script Groovy |
| `GET` | `/nodes` | Lista nodes/slaves |
| `GET` | `/node/{name}` | Detalhes de node |
| `POST` | `/node/{name}/enable` | Habilita node |
| `POST` | `/node/{name}/disable` | Desabilita node |
| `GET` | `/queue` | Fila de builds |

### Antigravity IDE Endpoints (Sprint 51)

| Método | Endpoint | Descrição |
|--------|----------|-----------|
| `POST` | `/antigravity/issue` | Receive Issue notifications |
| `GET` | `/antigravity/issues` | List pending issues for IDE |
| `POST` | `/antigravity/issues/{n}/ack` | Acknowledge issue |
| `DELETE` | `/antigravity/issues/clear` | Clear acknowledged |
| `POST` | `/analyze/failure` | Trigger failure analysis |

---

## 📱 Telegram Bot Integration (Sprint 51)

### Comandos Disponíveis

| Comando | Descrição |
|---------|-----------|
| `/builds` | Lista últimos 5 builds e2e-osi-layers |
| `/build <job>` | Dispara build (ex: `/build e2e-osi-layers`) |
| `/oracle` | Status do Vertex Oracle |
| `/issues` | Lista issues pendentes via MCP |
| `/scan isis` | Scan LocalStack (simulated) |
| `/scan osiris-ra` | Scan real AWS |
| `/status <job_id>` | Status de scan |
| `/report <job_id>` | Gerar relatório |

### Container Telegram Bot

```bash
podman run -d --name guardian-telegram-bot \
  --network guardian-net \
  -e TELEGRAM_BOT_TOKEN=<token> \
  -e GUARDIAN_API_URL=http://guardian-api:8000 \
  -e JENKINS_URL=http://192.168.1.11:8082 \
  -e JENKINS_USER=admin \
  -e JENKINS_PASS=admin \
  localhost/guardian-telegram-bot:v4.7
```

---

## 🛠️ MCP Tools (Python)

Ferramentas para comunicação MCP-to-MCP em `src/mcp/tools/jenkins.py`:

| Tool | Descrição |
|------|-----------|
| `jenkins_health` | Health check |
| `jenkins_list_jobs` | Listar jobs |
| `jenkins_get_builds` | Obter builds recentes |
| `jenkins_trigger_build` | Disparar build |
| `jenkins_node_status` | Status dos nodes |
| `jenkins_queue_info` | Info da fila |
| `jenkins_analyze_failure` | Análise de falha |
| `jenkins_get_issues` | Obter issues pendentes |
| `jenkins_ack_issue` | Reconhecer issue |

---

## 🛠️ Configuração

### Variáveis de Ambiente

| Variável | Default | Descrição |
|----------|---------|-----------|
| `JENKINS_URL` | `http://192.168.1.11:8082` | URL do Jenkins |
| `JENKINS_USER` | `admin` | Usuário |
| `JENKINS_PASS` | - | Senha/Token |
| `JENKINS_MCP_URL` | `http://192.168.1.11:3001` | URL do MCP Bridge |

### Container MCP Bridge

```bash
podman run -d \
  --name guardian-mcp-bridge \
  --network guardian-net \
  -p 3001:3001 \
  -e JENKINS_URL=http://192.168.1.11:8082 \
  -e JENKINS_USER=admin \
  -e JENKINS_PASS=admin \
  localhost/guardian-mcp-jenkins:v2.12.0
```

---

## 📊 Exemplos de Uso

### Health Check

```bash
curl http://192.168.1.11:3001/health
# {"status":"healthy","jenkins_version":"2.541.1","endpoints":64}
```

### Listar Jobs

```bash
curl http://192.168.1.11:3001/jobs
# {"jobs":[{"name":"e2e-osi-layers"}],"count":1}
```

### Disparar Build

```bash
curl -X POST http://192.168.1.11:3001/job/e2e-osi-layers/build
```

### Obter Issues Pendentes

```bash
curl http://192.168.1.11:3001/antigravity/issues
# {"issues":[{"number":457,"title":"[l3-network] Test failure"}]}
```

---

## 📁 Arquivos

| Arquivo | Função |
|---------|--------|
| `connector.py` | Cliente python-jenkins |
| `mcp_server.py` | FastAPI server |
| `Dockerfile` | Build do container |
| `src/mcp/tools/jenkins.py` | MCP Tools (9 funções) |
| `src/telegram_bot/bot.py` | Bot Telegram (15+ comandos) |

---

## 🔗 Referências

- [OpenAPI Docs](http://192.168.1.11:3001/docs)
- [connector.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/mcp_bridge/connector.py)
- [mcp_server.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/mcp_bridge/mcp_server.py)
- [jenkins.py (MCP Tools)](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/mcp/tools/jenkins.py)
- [bot.py (Telegram)](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/src/telegram_bot/bot.py)
