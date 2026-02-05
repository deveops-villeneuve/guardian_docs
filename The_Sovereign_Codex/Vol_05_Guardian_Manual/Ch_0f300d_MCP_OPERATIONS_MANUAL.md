---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_0f300d_MCP_OPERATIONS_MANUAL"
original_path: "Project_Documentations/09_Guides/MCP_OPERATIONS_MANUAL.md"
migration_date: "2026-01-31"
---

# Mcp Operations Manual

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MCP_OPERATIONS_MANUAL.md`*

---

# 🛠️ Guardian Agent MCP - Operations Manual

**Versão**: 3.5.3
**Status**: ✅ Production Ready
**Data**: Janeiro 2025

---

## 📋 Sumário Executivo

Este manual fornece instruções completas para operação, configuração e manutenção do Guardian Agent MCP Server em ambientes de produção.

---

## 🚀 Instalação e Setup Inicial

### **Pré-requisitos**

```bash
# Python 3.11+
python3 --version

# Dependências do sistema
pip install -r requirements-mcp.txt

# Dependências específicas do MCP
pip install httpx asyncio logging pydantic
```

### **1. Configuração Inicial**

#### **A. Configurar Variáveis de Ambiente**

Criar arquivo `.env`:
```bash
# Guardian API Configuration
GUARDIAN_API_URL=http://localhost:8000
GUARDIAN_API_KEY=your_secure_api_key_here

# MCP Server Configuration
MCP_MAX_RESPONSE_ITEMS=100
MCP_BATCH_MAX_CONCURRENT=10
MCP_BATCH_TIMEOUT_SECONDS=30
MCP_ENABLE_CONTEXT_AWARENESS=true

# Cache Configuration
MCP_CACHE_MAX_SIZE=100000000
MCP_CACHE_TTL_HIGH=3600
MCP_CACHE_TTL_MEDIUM=1800
MCP_CACHE_TTL_LOW=900

# Logging Configuration
MCP_LOG_LEVEL=INFO
MCP_LOG_FORMAT=json
```

#### **B. Validação da Configuração**

```bash
# Teste de conectividade com Guardian API
python -c "
from mcp.config import MCPConfig
from mcp.utils.client import GuardianAPIClient
import asyncio

async def test_connection():
    config = MCPConfig()
    client = GuardianAPIClient(config.guardian_api_url, config.guardian_api_key)
    try:
        response = await client.get('/health')
        print(f'✅ API Connection: {response}')
    except Exception as e:
        print(f'❌ API Connection Failed: {e}')

asyncio.run(test_connection())
"
```

### **2. Inicialização do MCP Server**

#### **A. Modo Standalone**

```python
# mcp_server_standalone.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def main():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Health check
    health = await server.health_check()
    print(f"🚀 MCP Server Health: {health}")

    # Iniciar servidor (implementação específica do cliente MCP)
    # await server.start()

if __name__ == "__main__":
    asyncio.run(main())
```

#### **B. Modo Integrado com Cliente LLM**

```python
# Exemplo para Claude Desktop
{
  "mcpServers": {
    "guardian-agent": {
      "command": "python",
      "args": ["mcp/server.py"],
      "env": {
        "GUARDIAN_API_URL": "http://localhost:8000",
        "GUARDIAN_API_KEY": "your_api_key"
      }
    }
  }
}
```

---

## 🔧 Operações Diárias

### **1. Verificação de Saúde do Sistema**

#### **A. Health Check Automatizado**

```bash
#!/bin/bash
# health_check_mcp.sh

echo "🔍 MCP Server Health Check"
python -c "
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def health_check():
    try:
        config = MCPConfig()
        server = GuardianAgentMCPServer(config)
        health = await server.health_check()

        if health['status'] == 'healthy':
            print('✅ MCP Server: HEALTHY')
            print(f'   - API Connectivity: {health["api_connectivity"]}')
            print(f'   - Tools Available: {health["tools_available"]}')
            print(f'   - Cache Hit Rate: {health["cache_stats"]["hit_rate"]:.2%}')
        else:
            print('❌ MCP Server: UNHEALTHY')
            print(f'   - Status: {health}')

    except Exception as e:
        print(f'❌ Health Check Failed: {e}')

asyncio.run(health_check())
"
```

#### **B. Monitoramento de Cache**

```bash
# cache_monitor.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def monitor_cache():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    stats = server.cache.get_stats()
    print("📊 Cache Statistics:")
    print(f"   Hits: {stats['hits']}")
    print(f"   Misses: {stats['misses']}")
    print(f"   Hit Rate: {stats['hit_rate']:.2%}")
    print(f"   Size: {stats['size_bytes'] / 1024 / 1024:.2f} MB")
    print(f"   Evictions: {stats['evictions']}")

asyncio.run(monitor_cache())
```

### **2. Gestão de Cache**

#### **A. Limpeza de Cache**

```python
# cache_cleanup.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def cleanup_cache():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Limpar cache expirado
    cleaned = await server.cleanup_expired_cache()
    print(f"🧹 Cache cleanup: {cleaned} items removed")

    # Estatísticas após limpeza
    stats = server.cache.get_stats()
    print(f"📊 Cache size after cleanup: {stats['size_bytes'] / 1024 / 1024:.2f} MB")

asyncio.run(cleanup_cache())
```

#### **B. Warmup de Cache**

```python
# cache_warmup.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def warmup_cache(account_ids):
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    for account_id in account_ids:
        print(f"🔥 Warming cache for account: {account_id}")

        # Pre-carregar dados principais
        await server.get_compliance_summary_with_context(
            account_id=account_id,
            context_query="executive summary"
        )

        await server.get_findings_with_context(
            account_id=account_id,
            context_query="critical issues",
            limit=50
        )

    stats = server.cache.get_stats()
    print(f"✅ Cache warmup complete. Hit rate: {stats['hit_rate']:.2%}")

# Uso
account_ids = ["123456789012", "987654321098"]
asyncio.run(warmup_cache(account_ids))
```

### **3. Logs e Monitoramento**

#### **A. Configuração de Logs**

```python
# logging_config.py
import logging
import json
from datetime import datetime

class MCPFormatter(logging.Formatter):
    def format(self, record):
        log_entry = {
            "timestamp": datetime.utcnow().isoformat(),
            "level": record.levelname,
            "logger": record.name,
            "message": record.getMessage(),
            "module": record.module,
            "function": record.funcName
        }

        if hasattr(record, 'mcp_context'):
            log_entry['mcp_context'] = record.mcp_context

        return json.dumps(log_entry)

# Configurar logger
logger = logging.getLogger('mcp')
handler = logging.StreamHandler()
handler.setFormatter(MCPFormatter())
logger.addHandler(handler)
logger.setLevel(logging.INFO)
```

#### **B. Monitoramento de Performance**

```bash
#!/bin/bash
# performance_monitor.sh

echo "📈 MCP Performance Monitor"

# Monitorar métricas por 60 segundos
timeout 60s python -c "
import asyncio
import time
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def monitor_performance():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    start_time = time.time()
    request_count = 0

    while time.time() - start_time < 60:  # 60 segundos
        try:
            # Teste de tool simples
            health = await server.health_check()
            request_count += 1

            if request_count % 10 == 0:
                stats = server.cache.get_stats()
                elapsed = time.time() - start_time
                rps = request_count / elapsed

                print(f'📊 {request_count} requests in {elapsed:.1f}s ({rps:.2f} RPS)')
                print(f'   Cache hit rate: {stats[\"hit_rate\"]:.2%}')

        except Exception as e:
            print(f'❌ Request failed: {e}')

        await asyncio.sleep(1)

asyncio.run(monitor_performance())
"
```

---

## 🔧 Configuração Avançada

### **1. Configurações de Performance**

#### **A. Otimização de Cache**

```python
# config_performance.py
from mcp.config import MCPConfig

# Configuração para alta performance
performance_config = MCPConfig(
    # Cache maior para reduzir misses
    cache_max_size=500_000_000,  # 500MB

    # TTLs otimizados baseados em padrões de uso
    cache_ttl_high=7200,    # 2 horas - scans completos
    cache_ttl_medium=3600,  # 1 hora - compliance dados
    cache_ttl_low=900,      # 15 min - findings dinâmicos

    # Batch processing otimizado
    batch_max_concurrent=20,     # Mais paralelismo
    batch_timeout_seconds=60,    # Timeout maior

    # Response limits
    max_response_items=500,      # Mais itens por resposta
    enable_context_awareness=True
)
```

#### **B. Configuração para Alta Disponibilidade**

```python
# config_ha.py
from mcp.config import MCPConfig

# Configuração para múltiplas instâncias
ha_config = MCPConfig(
    # Timeouts menores para failover rápido
    batch_timeout_seconds=15,

    # Cache menor para permitir múltiplas instâncias
    cache_max_size=100_000_000,  # 100MB por instância

    # Context awareness para balancear carga
    enable_context_awareness=True,
    max_response_items=200
)
```

### **2. Configurações de Segurança**

#### **A. Autenticação Avançada**

```python
# security_config.py
import os
from mcp.config import MCPConfig

# Configuração segura para produção
secure_config = MCPConfig(
    guardian_api_key=os.getenv('GUARDIAN_API_KEY'),
    guardian_api_url=os.getenv('GUARDIAN_API_URL'),

    # Logs de segurança
    log_level='INFO',

    # Rate limiting interno
    batch_max_concurrent=5,  # Mais conservador

    # Timeouts seguros
    request_timeout_seconds=30,
    batch_timeout_seconds=45
)

# Validação de configuração segura
def validate_security_config(config):
    assert config.guardian_api_key, "API key must be set"
    assert config.guardian_api_url.startswith('https'), "Use HTTPS in production"
    assert config.batch_max_concurrent <= 10, "Limit concurrent requests"

validate_security_config(secure_config)
```

---

## 🚨 Troubleshooting

### **1. Problemas Comuns**

#### **A. Conexão com Guardian API**

**Sintoma**: Erro de conexão ou timeout
```bash
# Diagnóstico
curl -H "Authorization: Bearer $GUARDIAN_API_KEY" \
     "$GUARDIAN_API_URL/health"

# Teste de conectividade MCP
python -c "
import asyncio
from mcp.utils.client import GuardianAPIClient

async def test_api():
    client = GuardianAPIClient('$GUARDIAN_API_URL', '$GUARDIAN_API_KEY')
    try:
        response = await client.get('/health')
        print('✅ API is reachable')
    except Exception as e:
        print(f'❌ API Error: {e}')

asyncio.run(test_api())
"
```

**Soluções**:
1. Verificar `GUARDIAN_API_URL` está correto
2. Validar `GUARDIAN_API_KEY` não expirou
3. Verificar conectividade de rede
4. Conferir se Guardian API está rodando

#### **B. Problemas de Cache**

**Sintoma**: Cache hit rate baixo ou performance ruim
```python
# cache_diagnostic.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def diagnose_cache():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    stats = server.cache.get_stats()

    print("🔍 Cache Diagnosis:")
    print(f"   Hit Rate: {stats['hit_rate']:.2%}")
    print(f"   Size: {stats['size_bytes'] / 1024 / 1024:.2f} MB")
    print(f"   Evictions: {stats['evictions']}")

    # Se hit rate < 50%, recomendar cache warmup
    if stats['hit_rate'] < 0.5:
        print("⚠️  Low cache hit rate! Consider warming cache.")

    # Se muitas evictions, aumentar tamanho
    if stats['evictions'] > 100:
        print("⚠️  High eviction rate! Consider increasing cache size.")

asyncio.run(diagnose_cache())
```

**Soluções**:
1. Executar cache warmup
2. Aumentar `MCP_CACHE_MAX_SIZE`
3. Ajustar TTLs baseado no padrão de uso
4. Verificar se múltiplas instâncias estão compartilhando cache

#### **C. Problemas de Performance**

**Sintoma**: Respostas lentas ou timeouts
```python
# performance_diagnostic.py
import asyncio
import time
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def diagnose_performance():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Teste de latência
    start = time.time()
    health = await server.health_check()
    latency = time.time() - start

    print(f"⏱️  Health check latency: {latency:.3f}s")

    if latency > 5.0:
        print("⚠️  High latency detected!")
        print("   Recommendations:")
        print("   - Check Guardian API performance")
        print("   - Reduce batch_max_concurrent")
        print("   - Increase cache TTLs")

    # Teste de throughput
    start = time.time()
    tasks = []
    for i in range(10):
        tasks.append(server.health_check())

    await asyncio.gather(*tasks)
    throughput_time = time.time() - start
    rps = 10 / throughput_time

    print(f"📊 Throughput: {rps:.2f} requests/second")

    if rps < 2.0:
        print("⚠️  Low throughput detected!")

asyncio.run(diagnose_performance())
```

### **2. Logs de Debug**

#### **A. Habilitar Debug Mode**

```bash
# Debug environment
export MCP_LOG_LEVEL=DEBUG
export MCP_LOG_FORMAT=detailed

# Executar com debug
python -m mcp.server --debug
```

#### **B. Análise de Logs**

```bash
# Filtrar logs MCP
tail -f mcp.log | grep "mcp"

# Análise de erros
grep "ERROR" mcp.log | tail -20

# Análise de performance
grep "latency\|timeout" mcp.log | tail -20
```

---

## 📊 Manutenção e Monitoramento

### **1. Rotinas de Manutenção**

#### **A. Backup de Configuração**

```bash
#!/bin/bash
# backup_config.sh

BACKUP_DIR="/backup/mcp/$(date +%Y%m%d)"
mkdir -p $BACKUP_DIR

# Backup configuração
cp .env $BACKUP_DIR/
cp mcp/config.py $BACKUP_DIR/

# Backup logs importantes
cp mcp.log $BACKUP_DIR/ 2>/dev/null || true

echo "✅ Configuration backed up to $BACKUP_DIR"
```

#### **B. Limpeza de Logs**

```bash
#!/bin/bash
# log_cleanup.sh

# Manter apenas últimos 10 dias de logs
find /var/log/mcp -name "*.log" -mtime +10 -delete

# Comprimir logs antigos
find /var/log/mcp -name "*.log" -mtime +3 -exec gzip {} \;

echo "🧹 Log cleanup completed"
```

### **2. Monitoramento Contínuo**

#### **A. Script de Monitoramento**

```python
# monitor_mcp.py
import asyncio
import json
import time
from datetime import datetime
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

class MCPMonitor:
    def __init__(self):
        self.config = MCPConfig()
        self.server = GuardianAgentMCPServer(self.config)
        self.metrics = []

    async def collect_metrics(self):
        try:
            health = await server.health_check()
            cache_stats = server.cache.get_stats()

            metrics = {
                "timestamp": datetime.utcnow().isoformat(),
                "status": health["status"],
                "api_connectivity": health["api_connectivity"],
                "cache_hit_rate": cache_stats["hit_rate"],
                "cache_size_mb": cache_stats["size_bytes"] / 1024 / 1024,
                "tools_available": health["tools_available"]
            }

            self.metrics.append(metrics)

            # Manter apenas últimas 1000 métricas
            if len(self.metrics) > 1000:
                self.metrics = self.metrics[-1000:]

        except Exception as e:
            print(f"❌ Metrics collection failed: {e}")

    async def run_monitoring(self, interval=60):
        print("📊 Starting MCP monitoring...")

        while True:
            await self.collect_metrics()
            await asyncio.sleep(interval)

# Executar monitoramento
monitor = MCPMonitor()
asyncio.run(monitor.run_monitoring())
```

---

## 🔄 Atualizações e Versionamento

### **1. Processo de Atualização**

```bash
#!/bin/bash
# update_mcp.sh

echo "🔄 Updating MCP Server..."

# Backup atual
./backup_config.sh

# Atualizar código
git pull origin main

# Instalar dependências
pip install -r requirements-mcp.txt

# Teste de saúde
python -c "
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def test_update():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)
    health = await server.health_check()

    if health['status'] == 'healthy':
        print('✅ Update successful!')
    else:
        print('❌ Update failed!')
        exit(1)

asyncio.run(test_update())
"

echo "✅ MCP Server updated successfully"
```

### **2. Versionamento**

```python
# version_check.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def check_version():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Informações de versão
    version_info = {
        "mcp_version": "3.5.3",
        "tools_count": len(server.available_tools()),
        "phases_completed": ["Fase 1", "Fase 2", "Fase 3"],
        "cache_enabled": True,
        "context_awareness": config.enable_context_awareness
    }

    print("📋 MCP Version Info:")
    for key, value in version_info.items():
        print(f"   {key}: {value}")

asyncio.run(check_version())
```

---

Este manual fornece uma base sólida para operação e manutenção do Guardian Agent MCP Server em produção. Para questões específicas ou problemas não cobertos, consulte a documentação de arquitetura ou entre em contato com a equipe de suporte.
