---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_dab9c9_MCP_TROUBLESHOOTING_GUIDE"
original_path: "Project_Documentations/09_Guides/MCP_TROUBLESHOOTING_GUIDE.md"
migration_date: "2026-01-31"
---

# Mcp Troubleshooting Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MCP_TROUBLESHOOTING_GUIDE.md`*

---

# 🔧 Guardian Agent MCP - Troubleshooting Guide

**Versão**: 3.5.3
**Status**: ✅ Production Ready
**Data**: Janeiro 2025

---

## 📋 Sumário Executivo

Este guia fornece soluções para problemas comuns e procedimentos de diagnóstico para o Guardian Agent MCP Server, facilitando a resolução rápida de issues em produção.

---

## 🚨 Problemas Críticos

### **1. MCP Server não inicia**

#### **Sintomas**
- Erro ao inicializar `GuardianAgentMCPServer`
- Falha na conexão com Guardian API
- Timeout durante inicialização

#### **Diagnóstico**
```bash
# 1. Verificar configuração básica
python -c "
import os
print('GUARDIAN_API_URL:', os.getenv('GUARDIAN_API_URL', 'NOT SET'))
print('GUARDIAN_API_KEY:', 'SET' if os.getenv('GUARDIAN_API_KEY') else 'NOT SET')
"

# 2. Testar conectividade com Guardian API
python -c "
import asyncio
import httpx

async def test_api():
    try:
        url = '${GUARDIAN_API_URL}/health'
        async with httpx.AsyncClient() as client:
            response = await client.get(url, timeout=10.0)
            print(f'✅ API Health: {response.status_code}')
            print(f'Response: {response.text[:200]}')
    except Exception as e:
        print(f'❌ API Connection Failed: {e}')

asyncio.run(test_api())
"

# 3. Testar inicialização MCP
python -c "
import asyncio
from mcp.config import MCPConfig
from mcp.server import GuardianAgentMCPServer

async def test_mcp_init():
    try:
        config = MCPConfig()
        server = GuardianAgentMCPServer(config)
        health = await server.health_check()
        print(f'✅ MCP Server: {health}')
    except Exception as e:
        print(f'❌ MCP Init Failed: {e}')
        import traceback
        traceback.print_exc()

asyncio.run(test_mcp_init())
"
```

#### **Soluções**
1. **API URL incorreta**: Verificar `GUARDIAN_API_URL` está correto
2. **API Key inválida**: Validar `GUARDIAN_API_KEY` não expirou
3. **Firewall/Network**: Verificar conectividade de rede
4. **Guardian API down**: Verificar se API está rodando

### **2. Tools MCP retornam erro 500**

#### **Sintomas**
- Tools retornam erro interno
- Logs mostram `HTTPError` ou `TimeoutError`
- Performance degradada

#### **Diagnóstico**
```bash
# 1. Verificar logs detalhados
export MCP_LOG_LEVEL=DEBUG
python examples/mcp_client_test.py --tool compliance

# 2. Testar endpoints individuais
curl -H "Authorization: Bearer $GUARDIAN_API_KEY" \
     "$GUARDIAN_API_URL/v1/compliance/summary?account_id=123456789012"

# 3. Verificar rate limiting
curl -H "Authorization: Bearer $GUARDIAN_API_KEY" \
     -I "$GUARDIAN_API_URL/v1/findings"
```

#### **Soluções**
1. **Rate Limiting**: Reduzir `MCP_BATCH_MAX_CONCURRENT`
2. **Timeout**: Aumentar `MCP_BATCH_TIMEOUT_SECONDS`
3. **API Issues**: Verificar logs da Guardian API
4. **Cache Issues**: Limpar cache ou ajustar TTL

---

## 🔍 Problemas de Performance

### **1. Cache Hit Rate Baixo**

#### **Sintomas**
- Cache hit rate < 60%
- Muitas evictions
- Resposta lenta

#### **Diagnóstico**
```python
# cache_performance_check.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def diagnose_cache():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    stats = server.cache.get_stats()

    print("🔍 Cache Performance Analysis:")
    print(f"   Hit Rate: {stats['hit_rate']:.2%}")
    print(f"   Cache Size: {stats['size_bytes'] / 1024 / 1024:.2f} MB")
    print(f"   Evictions: {stats['evictions']}")
    print(f"   Total Requests: {stats['hits'] + stats['misses']}")

    # Análise de problemas
    if stats['hit_rate'] < 0.6:
        print("⚠️  LOW HIT RATE - Recommendations:")
        print("   - Execute cache warmup")
        print("   - Increase cache TTLs")
        print("   - Check for cache key patterns")

    if stats['evictions'] > stats['hits'] * 0.1:
        print("⚠️  HIGH EVICTION RATE - Recommendations:")
        print("   - Increase MCP_CACHE_MAX_SIZE")
        print("   - Optimize cache key patterns")

asyncio.run(diagnose_cache())
```

#### **Soluções**
```bash
# 1. Cache Warmup
python -c "
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def warmup():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Pre-carregar dados principais
    account_ids = ['123456789012', '987654321098']

    for account_id in account_ids:
        print(f'🔥 Warming cache for {account_id}...')
        try:
            await server.get_compliance_summary_with_context(
                account_id=account_id,
                framework='multi',
                query_context='executive summary'
            )
        except Exception as e:
            print(f'   Error: {e}')

asyncio.run(warmup())
"

# 2. Ajustar configuração de cache
export MCP_CACHE_MAX_SIZE=200000000  # 200MB
export MCP_CACHE_TTL_HIGH=7200       # 2 horas
export MCP_CACHE_TTL_MEDIUM=3600     # 1 hora
```

### **2. Respostas Lentas**

#### **Sintomas**
- Latência > 10 segundos
- Timeouts frequentes
- Throughput baixo

#### **Diagnóstico**
```python
# performance_benchmark.py
import asyncio
import time
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def benchmark_performance():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    print("📊 Performance Benchmark:")

    # Teste de latência
    start = time.time()
    health = await server.health_check()
    latency = time.time() - start

    print(f"   Health Check Latency: {latency:.3f}s")

    if latency > 5.0:
        print("⚠️  HIGH LATENCY detected!")

    # Teste de throughput
    tasks = []
    start = time.time()

    for i in range(5):
        tasks.append(server.health_check())

    results = await asyncio.gather(*tasks, return_exceptions=True)
    total_time = time.time() - start
    successful = sum(1 for r in results if not isinstance(r, Exception))

    throughput = successful / total_time
    print(f"   Throughput: {throughput:.2f} requests/second")

    if throughput < 2.0:
        print("⚠️  LOW THROUGHPUT detected!")

asyncio.run(benchmark_performance())
```

#### **Soluções**
1. **Reduzir concorrência**: Diminuir `MCP_BATCH_MAX_CONCURRENT`
2. **Aumentar timeout**: Aumentar `MCP_BATCH_TIMEOUT_SECONDS`
3. **Otimizar Guardian API**: Verificar performance da API base
4. **Cache optimization**: Ajustar configurações de cache

---

## 🛠️ Problemas de Configuração

### **1. Variáveis de Ambiente**

#### **Problemas Comuns**
```bash
# ❌ Configuração incorreta
GUARDIAN_API_URL="http://localhost"  # Faltando porta
GUARDIAN_API_KEY=""                  # Vazio

# ✅ Configuração correta
GUARDIAN_API_URL="http://localhost:8000"
GUARDIAN_API_KEY="your-secure-api-key-here"
MCP_CACHE_MAX_SIZE=100000000
```

#### **Script de Validação**
```bash
#!/bin/bash
# validate_mcp_config.sh

echo "🔍 Validating MCP Configuration..."

# Verificar variáveis obrigatórias
required_vars=("GUARDIAN_API_URL" "GUARDIAN_API_KEY")

for var in "${required_vars[@]}"; do
    if [ -z "${!var}" ]; then
        echo "❌ $var is not set"
        exit 1
    else
        echo "✅ $var is set"
    fi
done

# Validar formato da URL
if [[ ! "$GUARDIAN_API_URL" =~ ^https?:// ]]; then
    echo "❌ GUARDIAN_API_URL must start with http:// or https://"
    exit 1
fi

echo "✅ Configuration validation passed"
```

### **2. Dependências**

#### **Verificação de Dependências**
```bash
# check_mcp_dependencies.py
import sys
import importlib

required_packages = [
    'httpx',
    'asyncio',
    'pydantic',
    'aiohttp'
]

missing_packages = []

for package in required_packages:
    try:
        importlib.import_module(package)
        print(f"✅ {package} is installed")
    except ImportError:
        print(f"❌ {package} is missing")
        missing_packages.append(package)

if missing_packages:
    print(f"\nInstall missing packages:")
    print(f"pip install {' '.join(missing_packages)}")
    sys.exit(1)
else:
    print("\n✅ All dependencies are installed")
```

---

## 🔍 Diagnóstico Avançado

### **1. Logs Detalhados**

#### **Configurar Logging Debug**
```python
# debug_logging.py
import logging
import sys

# Configurar logging detalhado para MCP
logging.basicConfig(
    level=logging.DEBUG,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    handlers=[
        logging.StreamHandler(sys.stdout),
        logging.FileHandler('mcp_debug.log')
    ]
)

# Habilitar logs específicos do MCP
mcp_logger = logging.getLogger('mcp')
mcp_logger.setLevel(logging.DEBUG)

# Testar com logs detalhados
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

config = MCPConfig()
server = GuardianAgentMCPServer(config)
```

### **2. Monitoramento de Métricas**

#### **Script de Monitoramento**
```python
# mcp_monitor.py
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
            health = await self.server.health_check()
            cache_stats = self.server.cache.get_stats()

            metrics = {
                "timestamp": datetime.utcnow().isoformat(),
                "status": health["status"],
                "api_connectivity": health["api_connectivity"],
                "cache_hit_rate": cache_stats["hit_rate"],
                "cache_size_mb": cache_stats["size_bytes"] / 1024 / 1024,
                "tools_available": health["tools_available"]
            }

            self.metrics.append(metrics)

            # Salvar métricas
            with open('mcp_metrics.json', 'w') as f:
                json.dump(self.metrics[-100:], f, indent=2)

            print(f"📊 Metrics: {metrics}")

        except Exception as e:
            print(f"❌ Metrics collection failed: {e}")

    async def run_monitoring(self, interval=60):
        print("📊 Starting MCP monitoring...")

        while True:
            await self.collect_metrics()
            await asyncio.sleep(interval)

# Executar monitoramento
monitor = MCPMonitor()
asyncio.run(monitor.run_monitoring(60))  # 60 segundos
```

---

## 🚨 Problemas Específicos por Tool

### **1. `scan_aws_resources` Issues**

#### **Problemas Comuns**
- Scan não inicia
- Scan trava indefinidamente
- Resultados incompletos

#### **Diagnóstico**
```python
# scan_troubleshooting.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def diagnose_scan_issues():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    # Testar scan com timeout
    try:
        scan_result = await asyncio.wait_for(
            server.scan_aws_resources(
                account_id="123456789012",
                services=["ec2"],
                scan_type="focused"
            ),
            timeout=30.0
        )
        print(f"✅ Scan completed: {scan_result}")

    except asyncio.TimeoutError:
        print("❌ Scan timeout - possível problema na Guardian API")

    except Exception as e:
        print(f"❌ Scan failed: {e}")
```

### **2. `get_compliance_summary` Issues**

#### **Problemas Comuns**
- Scores não calculados
- Framework não suportado
- Dados inconsistentes

#### **Diagnóstico**
```python
# compliance_troubleshooting.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def diagnose_compliance():
    config = MCPConfig()
    server = GuardianAgentMCPServer(config)

    account_id = "123456789012"

    # Testar diferentes frameworks
    frameworks = ["cis", "soc2", "multi"]

    for framework in frameworks:
        try:
            result = await server.get_compliance_summary(
                account_id=account_id,
                framework=framework
            )

            if "compliance_score" in result:
                score = result["compliance_score"]
                print(f"✅ {framework}: Score {score}")
            else:
                print(f"⚠️  {framework}: No score in result")

        except Exception as e:
            print(f"❌ {framework}: {e}")
```

---

## 📞 Escalação e Suporte

### **1. Coleta de Informações para Suporte**

```bash
#!/bin/bash
# collect_support_info.sh

echo "📋 Collecting MCP Support Information..."

# Informações do sistema
echo "=== SYSTEM INFO ===" > mcp_support_info.txt
uname -a >> mcp_support_info.txt
python --version >> mcp_support_info.txt
echo "" >> mcp_support_info.txt

# Configuração MCP
echo "=== MCP CONFIG ===" >> mcp_support_info.txt
env | grep MCP_ >> mcp_support_info.txt
env | grep GUARDIAN_ >> mcp_support_info.txt
echo "" >> mcp_support_info.txt

# Logs recentes
echo "=== RECENT LOGS ===" >> mcp_support_info.txt
tail -50 mcp_debug.log >> mcp_support_info.txt 2>/dev/null || echo "No debug logs found"
echo "" >> mcp_support_info.txt

# Health check
echo "=== HEALTH CHECK ===" >> mcp_support_info.txt
python -c "
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

async def health():
    try:
        config = MCPConfig()
        server = GuardianAgentMCPServer(config)
        health = await server.health_check()
        print('Health:', health)
    except Exception as e:
        print('Health check failed:', e)

asyncio.run(health())
" >> mcp_support_info.txt 2>&1

echo "✅ Support information collected in mcp_support_info.txt"
```

### **2. Contatos e Recursos**

- **Documentação**: `MCP_OPERATIONS_MANUAL.md`
- **Arquitetura**: `MCP_ARCHITECTURE_GUIDE.md`
- **Issues**: GitHub Issues do projeto
- **Logs**: Sempre incluir logs detalhados ao reportar problemas

---

Este guia deve resolver a maioria dos problemas comuns encontrados em produção. Para questões específicas não cobertas aqui, use o script de coleta de informações e entre em contato com a equipe de suporte.
