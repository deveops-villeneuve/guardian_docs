# Guardian MCP Jenkins API Reference

## 📋 Overview

O Guardian MCP Bridge oferece **100% de cobertura** da API Jenkins através de 64 endpoints REST. Esta documentação detalha todos os endpoints disponíveis.

**Versão:** v2.9.0  
**Base URL:** `http://192.168.1.11:3001`  
**Swagger UI:** `http://192.168.1.11:3001/docs`

---

## 📊 Resumo de Endpoints

| Categoria | Qtd | Descrição |
|-----------|-----|-----------|
| System | 4 | Informações do sistema |
| Jobs | 16 | Gerenciamento de jobs |
| Builds | 9 | Operações de build |
| Queue | 3 | Fila de builds |
| Nodes | 8 | Gerenciamento de nodes |
| Views | 7 | Gerenciamento de views |
| Plugins | 3 | Gerenciamento de plugins |
| Credentials | 7 | Gerenciamento de credentials |
| Folders | 2 | Gerenciamento de folders |
| Promotions | 5 | Gerenciamento de promotions |
| Groovy | 1 | Execução de scripts |
| Self-Healing | 1 | Auto-remediação |
| **Total** | **64** | |

---

## 🔧 System (4 endpoints)

### GET /health

Health check do servidor.

```bash
curl http://192.168.1.11:3001/health
```

**Response:**

```json
{
    "status": "healthy",
    "jenkins_version": "2.440.1",
    "jenkins_url": "http://192.168.1.11:8082",
    "api_coverage": "100%",
    "endpoints": 64
}
```

### GET /api/system/version

Retorna versão do Jenkins.

```bash
curl http://192.168.1.11:3001/api/system/version
```

### GET /api/system/info

Retorna informações do Master.

```bash
curl http://192.168.1.11:3001/api/system/info
```

### GET /api/system/whoami

Retorna informações do usuário autenticado.

```bash
curl http://192.168.1.11:3001/api/system/whoami
```

### POST /api/system/quiet-down

Prepara Jenkins para shutdown.

```bash
curl -X POST http://192.168.1.11:3001/api/system/quiet-down
```

---

## 📦 Jobs (16 endpoints)

### GET /api/jobs

Lista jobs com opção de filtrar por view.

```bash
curl "http://192.168.1.11:3001/api/jobs?folder_depth=0"
```

### GET /api/jobs/all

Lista todos os jobs recursivamente.

```bash
curl http://192.168.1.11:3001/api/jobs/all
```

### GET /api/jobs/count

Retorna número de jobs.

```bash
curl http://192.168.1.11:3001/api/jobs/count
```

### GET /api/jobs/search

Busca jobs por regex.

```bash
curl "http://192.168.1.11:3001/api/jobs/search?pattern=guardian-*"
```

### GET /api/jobs/{job_name}

Obtém informações de um job.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline
```

### GET /api/jobs/{job_name}/exists

Verifica se job existe.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/exists
```

### GET /api/jobs/{job_name}/config

Obtém config.xml de um job.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/config
```

### POST /api/jobs

Cria um novo job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs \
    -H "Content-Type: application/json" \
    -d '{"name": "new-job", "config_xml": "<project>...</project>"}'
```

### DELETE /api/jobs/{job_name}

Deleta um job.

```bash
curl -X DELETE http://192.168.1.11:3001/api/jobs/my-pipeline
```

### POST /api/jobs/copy

Copia um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/copy \
    -H "Content-Type: application/json" \
    -d '{"from_name": "source-job", "to_name": "dest-job"}'
```

### POST /api/jobs/rename

Renomeia um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/rename \
    -H "Content-Type: application/json" \
    -d '{"from_name": "old-name", "to_name": "new-name"}'
```

### POST /api/jobs/{job_name}/enable

Habilita um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/enable
```

### POST /api/jobs/{job_name}/disable

Desabilita um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/disable
```

### PUT /api/jobs/{job_name}/config

Atualiza configuração de um job.

```bash
curl -X PUT http://192.168.1.11:3001/api/jobs/my-pipeline/config \
    -H "Content-Type: application/json" \
    -d '{"config_xml": "<project>...</project>"}'
```

### POST /api/jobs/{job_name}/wipeout

Limpa workspace de um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/wipeout
```

### POST /api/jobs/validate-jenkinsfile

Valida sintaxe de Jenkinsfile.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/validate-jenkinsfile \
    -H "Content-Type: application/json" \
    -d '{"script": "pipeline { agent any }"}'
```

---

## 🔄 Builds (9 endpoints)

### POST /api/jobs/{job_name}/build

Dispara build de um job.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/build
```

Com parâmetros:

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/build \
    -H "Content-Type: application/json" \
    -d '{"parameters": {"BRANCH": "main", "ENV": "prod"}}'
```

### GET /api/jobs/{job_name}/builds/{build_number}

Obtém informações de um build.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42
```

### GET /api/jobs/{job_name}/builds/{build_number}/console

Obtém output do console.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42/console
```

### GET /api/jobs/{job_name}/builds/{build_number}/env

Obtém variáveis de ambiente.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42/env
```

### GET /api/jobs/{job_name}/builds/{build_number}/tests

Obtém relatório de testes.

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42/tests
```

### GET /api/jobs/{job_name}/builds/{build_number}/stages

Obtém stages (Pipeline).

```bash
curl http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42/stages
```

### POST /api/jobs/{job_name}/builds/{build_number}/stop

Para um build em execução.

```bash
curl -X POST http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42/stop
```

### DELETE /api/jobs/{job_name}/builds/{build_number}

Deleta um build.

```bash
curl -X DELETE http://192.168.1.11:3001/api/jobs/my-pipeline/builds/42
```

### GET /api/builds/running

Lista builds em execução.

```bash
curl http://192.168.1.11:3001/api/builds/running
```

---

## 📋 Queue (3 endpoints)

### GET /api/queue

Lista itens na fila.

```bash
curl http://192.168.1.11:3001/api/queue
```

### GET /api/queue/{item_id}

Obtém informações de um item.

```bash
curl http://192.168.1.11:3001/api/queue/123
```

### DELETE /api/queue/{item_id}

Cancela um item na fila.

```bash
curl -X DELETE http://192.168.1.11:3001/api/queue/123
```

---

## 🖥️ Nodes (8 endpoints)

### GET /api/nodes

Lista todos os nodes.

```bash
curl http://192.168.1.11:3001/api/nodes
```

### GET /api/nodes/{node_name}

Obtém informações de um node.

```bash
curl http://192.168.1.11:3001/api/nodes/agent-01
```

### GET /api/nodes/{node_name}/exists

Verifica se node existe.

```bash
curl http://192.168.1.11:3001/api/nodes/agent-01/exists
```

### GET /api/nodes/{node_name}/config

Obtém configuração XML.

```bash
curl http://192.168.1.11:3001/api/nodes/agent-01/config
```

### POST /api/nodes

Cria um novo node.

```bash
curl -X POST http://192.168.1.11:3001/api/nodes \
    -H "Content-Type: application/json" \
    -d '{
        "name": "new-agent",
        "num_executors": 4,
        "remote_fs": "/home/jenkins",
        "labels": "docker linux"
    }'
```

### DELETE /api/nodes/{node_name}

Deleta um node.

```bash
curl -X DELETE http://192.168.1.11:3001/api/nodes/agent-01
```

### POST /api/nodes/{node_name}/enable

Habilita um node.

```bash
curl -X POST http://192.168.1.11:3001/api/nodes/agent-01/enable
```

### POST /api/nodes/{node_name}/disable

Desabilita um node.

```bash
curl -X POST "http://192.168.1.11:3001/api/nodes/agent-01/disable?reason=Maintenance"
```

---

## 👁️ Views (7 endpoints)

### GET /api/views

Lista todas as views.

```bash
curl http://192.168.1.11:3001/api/views
```

### GET /api/views/{view_name}

Obtém informações de uma view.

```bash
curl http://192.168.1.11:3001/api/views/my-view
```

### GET /api/views/{view_name}/exists

Verifica se view existe.

```bash
curl http://192.168.1.11:3001/api/views/my-view/exists
```

### GET /api/views/{view_name}/config

Obtém configuração XML.

```bash
curl http://192.168.1.11:3001/api/views/my-view/config
```

### POST /api/views

Cria uma nova view.

```bash
curl -X POST "http://192.168.1.11:3001/api/views?name=new-view" \
    -H "Content-Type: application/json" \
    -d '{"config_xml": "<listView>...</listView>"}'
```

### DELETE /api/views/{view_name}

Deleta uma view.

```bash
curl -X DELETE http://192.168.1.11:3001/api/views/my-view
```

### PUT /api/views/{view_name}/config

Atualiza configuração.

```bash
curl -X PUT http://192.168.1.11:3001/api/views/my-view/config \
    -H "Content-Type: application/json" \
    -d '{"config_xml": "<listView>...</listView>"}'
```

---

## 🔌 Plugins (3 endpoints)

### GET /api/plugins

Lista todos os plugins.

```bash
curl http://192.168.1.11:3001/api/plugins
```

### GET /api/plugins/{plugin_name}

Obtém informações de um plugin.

```bash
curl http://192.168.1.11:3001/api/plugins/git
```

### POST /api/plugins/{plugin_name}/install

Instala um plugin.

```bash
curl -X POST "http://192.168.1.11:3001/api/plugins/docker-plugin/install?include_dependencies=true"
```

---

## 🔐 Credentials (7 endpoints)

### GET /api/credentials/{folder_name}

Lista credentials em um folder.

```bash
curl http://192.168.1.11:3001/api/credentials/my-folder
```

### GET /api/credentials/{folder_name}/{credential_name}

Obtém informações.

```bash
curl http://192.168.1.11:3001/api/credentials/my-folder/my-cred
```

### GET /api/credentials/{folder_name}/{credential_name}/exists

Verifica se existe.

```bash
curl http://192.168.1.11:3001/api/credentials/my-folder/my-cred/exists
```

### GET /api/credentials/{folder_name}/{credential_name}/config

Obtém configuração XML.

```bash
curl http://192.168.1.11:3001/api/credentials/my-folder/my-cred/config
```

### POST /api/credentials

Cria uma credential.

```bash
curl -X POST http://192.168.1.11:3001/api/credentials \
    -H "Content-Type: application/json" \
    -d '{
        "folder_name": "my-folder",
        "config_xml": "<credential>...</credential>"
    }'
```

### DELETE /api/credentials/{folder_name}/{credential_name}

Deleta uma credential.

```bash
curl -X DELETE http://192.168.1.11:3001/api/credentials/my-folder/my-cred
```

---

## 📁 Folders (2 endpoints)

### POST /api/folders/{folder_name}

Cria um folder.

```bash
curl -X POST http://192.168.1.11:3001/api/folders/my-folder
```

### GET /api/folders/{folder_name}/is-folder

Verifica se é CloudBees Folder.

```bash
curl http://192.168.1.11:3001/api/folders/my-folder/is-folder
```

---

## 🏆 Promotions (5 endpoints)

### GET /api/jobs/{job_name}/promotions

Lista promotions.

```bash
curl http://192.168.1.11:3001/api/jobs/my-job/promotions
```

### GET /api/jobs/{job_name}/promotions/{promotion_name}

Obtém informações.

```bash
curl http://192.168.1.11:3001/api/jobs/my-job/promotions/prod
```

### GET /api/jobs/{job_name}/promotions/{promotion_name}/exists

Verifica se existe.

```bash
curl http://192.168.1.11:3001/api/jobs/my-job/promotions/prod/exists
```

### POST /api/promotions

Cria uma promotion.

```bash
curl -X POST http://192.168.1.11:3001/api/promotions \
    -H "Content-Type: application/json" \
    -d '{
        "name": "prod",
        "job_name": "my-job",
        "config_xml": "<promotion>...</promotion>"
    }'
```

### DELETE /api/jobs/{job_name}/promotions/{promotion_name}

Deleta uma promotion.

```bash
curl -X DELETE http://192.168.1.11:3001/api/jobs/my-job/promotions/prod
```

---

## 📜 Groovy (1 endpoint)

### POST /api/groovy

Executa script Groovy no Jenkins.

```bash
curl -X POST http://192.168.1.11:3001/api/groovy \
    -H "Content-Type: application/json" \
    -d '{"script": "println Jenkins.instance.version"}'
```

Em um node específico:

```bash
curl -X POST http://192.168.1.11:3001/api/groovy \
    -H "Content-Type: application/json" \
    -d '{"script": "println System.getenv()", "node": "agent-01"}'
```

---

## 🔄 Self-Healing (1 endpoint)

### POST /analyze

Inicia auto-remediação de falha.

```bash
curl -X POST http://192.168.1.11:3001/analyze \
    -H "Content-Type: application/json" \
    -d '{"job_name": "guardian-healing-demo"}'
```

**Response:**

```json
{
    "status": "success",
    "attempts": 1,
    "message": "Fixed and rebuilt successfully",
    "analysis": {
        "root_cause": "Script não encontrado",
        "suggested_fix": "Substituir comando por echo",
        "severity": "MEDIUM",
        "confidence": 0.95
    }
}
```

---

## 🐳 Deploy

### Build

```bash
cd jenkins/core/mcp_bridge
./build.sh
```

### Run

```bash
podman run -d \
    --name guardian-mcp-bridge \
    -p 3001:3001 \
    -e JENKINS_URL=http://192.168.1.11:8082 \
    -e JENKINS_USER=villeneuve \
    -e JENKINS_TOKEN=your-token \
    -e VAULT_ADDR=http://localhost:8200 \
    -e VAULT_TOKEN=your-vault-token \
    guardian-mcp-jenkins:v2.9.0
```

---

## 📅 Version History

| Version | Date | Changes |
|---------|------|---------|
| v2.9.0 | 2026-02-03 | 100% API Coverage (64 endpoints) |
| v2.8.0 | 2026-02-03 | Self-Healing Loop + Vault |
| v2.6.0 | 2026-02-02 | Initial release |

---

**Autor:** Villeneuve  
**Data:** February 3, 2026  
**Sovereign Codex:** v5.4
