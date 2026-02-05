---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_496558_GEMINI_QUICKSTART"
original_path: "Project_Documentations/09_Guides/GEMINI_QUICKSTART.md"
migration_date: "2026-01-31"
---

# Gemini Quickstart

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/GEMINI_QUICKSTART.md`*

---

# 🚀 Guia Rápido: Gemini Pro + Guardian Agent

**Versão**: 3.5.5
**Para**: Assinantes Gemini Pro
**Tempo**: 5 minutos

---

## ⚡ Início Rápido (3 comandos)

```bash
# 1. Configurar sua API key
export GOOGLE_API_KEY=AIzaSy...  # Sua chave de assinante

# 2. Testar conexão
poetry run python test_gemini_quick.py

# 3. Usar assistente interativo
poetry run python examples/gemini_assistant.py
```

---

## 🎯 Teste Rápido da Integração

### **Opção 1: Teste Automatizado**

```bash
# Teste completo em 30 segundos
GOOGLE_API_KEY=sua_chave poetry run python test_gemini_quick.py

# O que será testado:
# ✅ MCP Server funcionando
# ✅ Gemini Pro respondendo
# ✅ Function calling ativo
# ✅ Integração completa
```

### **Opção 2: Assistente Interativo**

```bash
# Conversar com o assistente
GOOGLE_API_KEY=sua_chave poetry run python examples/gemini_assistant.py

# Exemplo de conversa:
# 💬 Você: Qual é a situação de compliance da conta 846547320482?
# 🔧 Gemini usando function: get_compliance_summary
# 🤖 Gemini: A conta AWS 846547320482 possui...
```

### **Opção 3: Demo Automatizado**

```bash
# Ver demonstração completa
GOOGLE_API_KEY=sua_chave poetry run python examples/gemini_assistant.py --auto

# Executa 3 perguntas automaticamente:
# 1. Status de compliance
# 2. Problemas críticos
# 3. Iniciar scan
```

### **Opção 4: Modo Comparação**

```bash
# Comparar dados MCP vs análise Gemini
GOOGLE_API_KEY=sua_chave poetry run python examples/gemini_assistant.py --compare
```

---

## 📝 Exemplo de Código Mínimo

```python
from examples.gemini_assistant import GeminiAWSAssistant
import asyncio

async def main():
    # Sua API key de assinante
    assistant = GeminiAWSAssistant(
        gemini_api_key="AIzaSy..."  # Sua chave aqui
    )

    # Perguntar sobre compliance
    response = await assistant.send_message(
        "Qual é a situação de segurança da minha conta AWS 846547320482?"
    )
    print(response)

    # Continuar conversando
    response = await assistant.send_message(
        "Quais são os 3 problemas mais urgentes?"
    )
    print(response)

    # Pedir para fazer um scan
    response = await assistant.send_message(
        "Faça um scan completo de EC2, S3 e IAM agora"
    )
    print(response)

asyncio.run(main())
```

---

## 🏆 Vantagens da sua Assinatura Gemini Pro

Como assinante, você tem acesso a:

### **1. Limites Maiores**
- ✅ Mais requisições por minuto
- ✅ Quotas maiores
- ✅ Prioridade no processamento

### **2. Context Window Massivo**
- ✅ **1 milhão de tokens**
- ✅ Analise infraestrutura completa de uma vez
- ✅ Histórico completo de conversas

### **3. Multimodalidade**
- ✅ Texto + Imagens + Vídeo
- ✅ Futuro: Screenshots do console AWS
- ✅ Futuro: Diagramas de arquitetura

### **4. Performance Premium**
- ✅ Latência ainda menor
- ✅ Respostas mais rápidas
- ✅ Melhor experiência

---

## 🎯 Casos de Uso Ideais

### **1. Análises Executivas Completas**

```python
response = await assistant.send_message("""
Preciso de um relatório executivo completo para o board:

1. Status geral de compliance (CIS, SOC2, PCI-DSS)
2. Top 10 problemas críticos de segurança
3. Recursos mais vulneráveis
4. Tendências dos últimos 30 dias
5. Roadmap de remediação de 90 dias
6. Estimativa de custo de não conformidade
7. Benchmarking com indústria

Seja detalhado e use dados reais da conta 846547320482.
""")
```

### **2. Análise de Infraestrutura Completa**

```python
# Com 1M tokens, você pode analisar TUDO de uma vez
response = await assistant.send_message("""
Analise TODA a minha infraestrutura AWS:

- Todos os 17 serviços escaneados
- Todas as regiões
- Todos os recursos
- Todos os findings
- Todas as configurações

Identifique:
- Padrões de problemas
- Vulnerabilidades críticas
- Riscos de segurança
- Oportunidades de otimização
- Recomendações priorizadas
""")
```

### **3. Assistente de Segurança Contínuo**

```python
# Monitoramento 24/7
while True:
    response = await assistant.send_message(
        "Há algum novo problema crítico de segurança nas últimas 2 horas?"
    )

    if "CRÍTICO" in response.upper() or "CRITICAL" in response.upper():
        send_alert_to_slack(response)
        send_email_to_security_team(response)

    await asyncio.sleep(7200)  # A cada 2 horas
```

### **4. Planejamento de Compliance**

```python
response = await assistant.send_message("""
Preciso passar em uma auditoria SOC2 em 90 dias.

Com base no estado atual da conta 846547320482:

1. Crie um plano de 90 dias semana-por-semana
2. Priorize as ações mais críticas
3. Identifique dependências entre tarefas
4. Estime esforço necessário para cada item
5. Sugira responsáveis (perfis de equipe)
6. Indique quick wins vs projetos longos
7. Calcule probabilidade de sucesso
""")
```

---

## 🔧 Personalização Avançada

### **Configurar MCP Server**

```python
from mcp.config import MCPConfig

# Configuração personalizada
custom_config = MCPConfig(
    guardian_api_url="http://localhost:8000/v1",
    guardian_api_key="local-api-key-1",
    cache_ttl_minutes=60,  # Cache mais longo
    max_concurrent_requests=20,  # Mais requisições paralelas
    enable_context_awareness=True
)

assistant = GeminiAWSAssistant(
    gemini_api_key="AIzaSy...",
    mcp_config=custom_config
)
```

### **Ajustar Comportamento do Gemini**

```python
# Criar modelo customizado
import google.generativeai as genai

generation_config = genai.types.GenerationConfig(
    temperature=0.2,  # Mais determinístico
    top_p=0.95,
    top_k=40,
    max_output_tokens=8192,
)

safety_settings = [
    {
        "category": "HARM_CATEGORY_HARASSMENT",
        "threshold": "BLOCK_NONE"
    }
]

model = genai.GenerativeModel(
    'gemini-1.5-pro-latest',
    generation_config=generation_config,
    safety_settings=safety_settings,
    tools=GEMINI_TOOLS
)
```

---

## 📊 Monitoramento de Uso

```python
# Ver estatísticas do cache MCP
async with GuardianAgentMCPServer() as mcp:
    stats = mcp.get_cache_stats()
    print(f"Cache Hit Rate: {stats['hit_rate_percent']}%")
    print(f"Requests Saved: {stats['hits']}")
```

---

## 🚨 Troubleshooting

### **Erro: "quota exceeded"**

Mesmo como assinante, pode haver limites. Ajuste a configuração:

```python
mcp_config = MCPConfig(
    max_concurrent_requests=10,  # Reduzir concorrência
    request_timeout_seconds=60   # Aumentar timeout
)
```

### **Erro: "context too long"**

Mesmo com 1M tokens, pode exceder. Use sumarização:

```python
# Ativar sumarização inteligente
response = await assistant.send_message(
    "Resuma os 100 findings mais críticos em formato executivo"
)
```

### **Erro: "API key invalid"**

```bash
# Verificar API key
echo $GOOGLE_API_KEY

# Reconfigurar
export GOOGLE_API_KEY=AIzaSy...

# Ou passar direto no código
assistant = GeminiAWSAssistant(gemini_api_key="AIzaSy...")
```

---

## 📚 Documentação Completa

- **Guia de Integração**: `MCP_LLM_INTEGRATION_GUIDE.md`
- **Exemplos**: `examples/README_LLM_INTEGRATION.md`
- **Arquitetura MCP**: `MCP_ARCHITECTURE_GUIDE.md`
- **Código do Assistente**: `examples/gemini_assistant.py`

---

## 🎉 Próximos Passos

### **1. Teste Agora (2 minutos)**

```bash
# Configure e teste
export GOOGLE_API_KEY=sua_chave
poetry run python test_gemini_quick.py
```

### **2. Use Interativamente (5 minutos)**

```bash
# Converse com o assistente
poetry run python examples/gemini_assistant.py
```

### **3. Integre ao seu Workflow**

```python
# Crie seu próprio script
from examples.gemini_assistant import GeminiAWSAssistant

# Seu código aqui...
```

### **4. Escale para Produção**

- Configure monitoramento
- Implemente rate limiting
- Configure alertas
- Documente processos

---

## 💡 Dicas Pro

### **Dica 1: Use Context Awareness**

```python
# O MCP já sabe o contexto, seja específico nas perguntas
response = await assistant.send_message(
    "Para a auditoria de amanhã, preciso saber: estamos em conformidade com SOC2?"
)
```

### **Dica 2: Aproveite o Context Window**

```python
# Uma pergunta pode incluir MUITA informação
response = await assistant.send_message("""
Contexto: Sou CTO de uma fintech com 50 engenheiros.
Temos auditoria SOC2 em 30 dias.
Budget: R$ 100k para remediação.
Equipe disponível: 5 DevOps em tempo integral.

Pergunta: Com base na conta 846547320482,
crie um plano executável de 30 dias para passar na auditoria.
""")
```

### **Dica 3: Conversação Multi-Turn**

```python
# Continue a conversa, o Gemini lembra de tudo
await assistant.send_message("Status de compliance?")
await assistant.send_message("Problemas críticos?")
await assistant.send_message("Como resolver o problema #1?")
await assistant.send_message("Quanto tempo leva?")
await assistant.send_message("Precisa de aprovação de segurança?")
```

---

## 🚀 Você está pronto!

Como assinante Gemini Pro, você tem acesso a:

✅ **1M tokens** de context
✅ **Limites maiores** de requisições
✅ **Performance premium**
✅ **Multimodalidade**
✅ **Integração completa** com MCP Server

**Comece agora:**

```bash
export GOOGLE_API_KEY=sua_chave_de_assinante
poetry run python examples/gemini_assistant.py
```

**🎉 Aproveite todo o poder do Gemini Pro + Guardian Agent!**
