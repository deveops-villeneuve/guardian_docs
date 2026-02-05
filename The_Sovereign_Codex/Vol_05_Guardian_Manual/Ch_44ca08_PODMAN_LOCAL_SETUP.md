---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_44ca08_PODMAN_LOCAL_SETUP"
original_path: "Project_Documentations/09_Guides/PODMAN_LOCAL_SETUP.md"
migration_date: "2026-01-31"
---

# Podman Local Setup

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/PODMAN_LOCAL_SETUP.md`*

---

# 🐳 Guardian Agent Enterprise - Setup Local com Podman

**Versão**: 3.5.1 - **v3.5.1 RELEASE: Containerização Podman + Celery Stack**
**Status**: Production Ready

Este guia explica como executar a API do Guardian Agent Enterprise localmente usando Podman (ou Docker) com a **stack completa** incluindo Redis, Celery Workers e Flower.

## 📋 Pré-requisitos

### 1. **Podman + Podman Compose** (ou Docker + Docker Compose)
```bash
# Red Hat/CentOS/Fedora
sudo dnf install podman podman-compose

# Ubuntu/Debian
sudo apt install podman podman-compose

# Ou usar Docker Compose se disponível
```

### 2. **AWS Credentials**
Configure suas credenciais AWS:
```bash
export AWS_ACCESS_KEY_ID=your_aws_access_key
export AWS_SECRET_ACCESS_KEY=your_aws_secret_key
export AWS_DEFAULT_REGION=us-east-1

# Opcionalmente, para credenciais temporárias
export AWS_SESSION_TOKEN=your_session_token
```

### 3. **Portas Disponíveis**
Certifique-se que as seguintes portas estão livres:
- `8000` - API Gateway (FastAPI)
- `6379` - Redis
- `27017` - MongoDB
- `5555` - Celery Flower (monitoramento)

## 🚀 Execução Rápida

### Opção 1: Script Automático (Recomendado)
```bash
# Clone o repositório e navegue até ele
cd guardian_agent_enterprise

# Execute o script automático
./scripts/run-with-podman.sh
```

### Opção 2: Comando Manual
```bash
# 1. Criar arquivo .env (ou configurar variáveis de ambiente)
cat > .env << EOF
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_DEFAULT_REGION=us-east-1
SECRET_KEY=dev-secret-key-change-for-production
EOF

# 2. Iniciar os serviços
podman-compose -f docker-compose.podman.yml up -d

# 3. Verificar se está funcionando
curl http://localhost:8000/health
```

## 🔧 Configuração Detalhada

### Arquivo docker-compose.podman.yml

O arquivo inclui os seguintes serviços:

1. **api-gateway** - FastAPI principal
2. **celery-worker** - Worker para processamento assíncrono
3. **redis** - Broker para Celery
4. **mongodb** - Base de dados principal
5. **flower** - Interface de monitoramento Celery

### Variáveis de Ambiente Importantes

```bash
# AWS (OBRIGATÓRIO)
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_DEFAULT_REGION=us-east-1

# API Gateway
SECRET_KEY=your-secret-key
API_HOST=0.0.0.0
API_PORT=8000

# Banco de dados
MONGO_URI=mongodb://admin:password@mongodb:27017/guardian_agent?authSource=admin
DB_NAME=guardian_agent

# Redis
REDIS_URL=redis://redis:6379/0
```

## 📊 Verificação e Testes

### 1. **Health Check**
```bash
curl http://localhost:8000/health
```

Resposta esperada:
```json
{
  "status": "healthy",
  "version": "3.5.0",
  "service": "guardian-agent-api-gateway"
}
```

### 2. **Swagger UI**
Acesse: http://localhost:8000/docs

### 3. **Métricas**
```bash
curl http://localhost:8000/metrics
```

### 4. **Celery Flower**
Acesse: http://localhost:5555

## 🔑 Autenticação

A API usa autenticação via JWT ou API Key:

### Headers Obrigatórios:
```bash
# Opção 1: Bearer Token
Authorization: Bearer your-jwt-token

# Opção 2: API Key
X-API-Key: your-api-key
```

Para desenvolvimento, você pode configurar API Keys no `.env`:
```bash
API_KEYS=dev-key-1,dev-key-2
```

## 🛠️ Comandos Úteis

### Gerenciamento de Containers
```bash
# Ver status
podman-compose -f docker-compose.podman.yml ps

# Ver logs
podman-compose -f docker-compose.podman.yml logs -f api-gateway
podman-compose -f docker-compose.podman.yml logs -f celery-worker

# Parar serviços
podman-compose -f docker-compose.podman.yml down

# Reiniciar um serviço específico
podman-compose -f docker-compose.podman.yml restart api-gateway

# Reconstruir imagens
podman-compose -f docker-compose.podman.yml build --no-cache
```

### Debugging
```bash
# Entrar no container da API
podman-compose -f docker-compose.podman.yml exec api-gateway bash

# Ver logs em tempo real
podman-compose -f docker-compose.podman.yml logs -f

# Verificar conectividade entre containers
podman-compose -f docker-compose.podman.yml exec api-gateway ping redis
podman-compose -f docker-compose.podman.yml exec api-gateway ping mongodb
```

## 🧪 Testando a API

### 1. **Iniciar um Scan**
```bash
curl -X POST "http://localhost:8000/v1/scans" \
  -H "Authorization: Bearer your-token" \
  -H "Content-Type: application/json" \
  -d '{
    "account_id": "123456789012",
    "regions": ["us-east-1"],
    "services": ["ec2", "s3"]
  }'
```

### 2. **Verificar Status do Scan**
```bash
curl "http://localhost:8000/v1/scans/job-id-here" \
  -H "Authorization: Bearer your-token"
```

### 3. **Consultar Findings**
```bash
curl "http://localhost:8000/v1/findings?service=ec2&severity=high" \
  -H "Authorization: Bearer your-token"
```

### 4. **Análise Síncrona de Recurso**
```bash
curl "http://localhost:8000/v1/resources/aws/ec2/instances/i-1234567890abcdef0" \
  -H "Authorization: Bearer your-token"
```

## 🔧 Solução de Problemas

### Problema: "Connection refused" nos health checks
```bash
# Aguardar mais tempo para os serviços iniciarem
sleep 30
curl http://localhost:8000/health
```

### Problema: AWS credentials não funcionam
```bash
# Verificar se as variáveis estão definidas
env | grep AWS

# Testar conectividade AWS
podman-compose -f docker-compose.podman.yml exec api-gateway aws sts get-caller-identity
```

### Problema: Redis ou MongoDB não conectam
```bash
# Verificar se os serviços estão rodando
podman-compose -f docker-compose.podman.yml ps

# Verificar logs
podman-compose -f docker-compose.podman.yml logs redis
podman-compose -f docker-compose.podman.yml logs mongodb
```

### Problema: Celery Worker não processa tarefas
```bash
# Verificar logs do worker
podman-compose -f docker-compose.podman.yml logs -f celery-worker

# Verificar conexão com Redis
podman-compose -f docker-compose.podman.yml exec celery-worker redis-cli -h redis ping
```

## 📈 Monitoramento

### Métricas Disponíveis
- **API Gateway**: http://localhost:8000/metrics
- **Celery Flower**: http://localhost:5555
- **Logs**: `podman-compose -f docker-compose.podman.yml logs -f`

### Logs Estruturados
Os logs seguem formato JSON estruturado para fácil análise e integração com sistemas de monitoramento.

## 🎯 Próximos Passos

Após o setup local funcionando:

1. **Configurar autenticação** adequada para produção
2. **Ajustar rate limiting** conforme necessário
3. **Configurar monitoramento** e alertas
4. **Implementar backup** do MongoDB
5. **Considerar deployment** em ambiente cloud

## 📞 Suporte

Para problemas específicos:
1. Verificar logs detalhados
2. Confirmar configuração AWS
3. Testar conectividade entre serviços
4. Consultar documentação da API em `/docs`
