---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_c74575_README_LLM_INTEGRATION"
original_path: "infrastructure/examples/README_LLM_INTEGRATION.md"
migration_date: "2026-01-31"
---

# Readme Llm Integration

> *From 📙 O Território Físico | Source: `infrastructure/examples/README_LLM_INTEGRATION.md`*

---

# 🤖 Exemplos de Integração MCP + LLMs

Este diretório contém exemplos práticos de como integrar o **Guardian Agent MCP Server** com diferentes LLMs (Large Language Models).

## 📁 Arquivos Disponíveis

| Arquivo | LLM | Descrição | Status |
|---------|-----|-----------|--------|
| `claude_assistant.py` | Claude 3+ | Assistente usando Anthropic Claude | ✅ Pronto |
| `gpt4_assistant.py` | GPT-4 | Assistente usando OpenAI GPT-4 | ✅ Pronto |
| `gemini_assistant.py` | Gemini Pro | Assistente usando Google Gemini Pro | ✅ Pronto |
| `mcp_client_test.py` | N/A | Teste básico do MCP Server | ✅ Funcionando |

---

## 🚀 Começando

### **Pré-requisitos**

1. **MCP Server rodando**:
   ```bash
   # Verificar se está funcionando
   poetry run python examples/mcp_client_test.py
   ```

2. **API Keys dos LLMs**:
   - **Claude**: Obter em https://console.anthropic.com/
   - **GPT-4**: Obter em https://platform.openai.com/

3. **Instalar bibliotecas**:
   ```bash
   # Para Claude
   pip install anthropic

   # Para GPT-4
   pip install openai

   # Para Gemini Pro
   pip install google-generativeai
   ```

---

## 🤖 Exemplo 1: Claude Assistant

### **Configuração**

```bash
# Configurar API key
export ANTHROPIC_API_KEY=sk-ant-api03-...

# Testar
poetry run python examples/claude_assistant.py
```

### **Modo Interativo**

```bash
poetry run python examples/claude_assistant.py
```

Exemplo de conversa:
```
💬 Você: Qual é a situação de compliance da conta 846547320482?
🔧 Claude usando tool: get_compliance_summary
🤖 Assistente:
A conta AWS 846547320482 está atualmente com compliance score de 0.0...
```

### **Modo Automatizado**

```bash
poetry run python examples/claude_assistant.py --auto
```

Executa perguntas pré-definidas automaticamente.

### **Uso Programático**

```python
from examples.claude_assistant import ClaudeAWSAssistant
import asyncio

async def main():
    assistant = ClaudeAWSAssistant(
        anthropic_api_key="sk-ant-..."
    )

    response = await assistant.chat(
        "What are my critical security issues?"
    )
    print(response)

asyncio.run(main())
```

---

## 🔮 Exemplo 2: GPT-4 Assistant

### **Configuração**

```bash
# Configurar API key
export OPENAI_API_KEY=sk-...

# Testar
poetry run python examples/gpt4_assistant.py
```

### **Modo Interativo**

```bash
poetry run python examples/gpt4_assistant.py
```

Exemplo de conversa:
```
💬 You: What's the compliance status of account 846547320482?
🔧 GPT-4 usando function: get_compliance_summary
🤖 Assistant:
The AWS account 846547320482 currently has a compliance score of 0.0...
```

### **Modo Automatizado**

```bash
poetry run python examples/gpt4_assistant.py --auto
```

### **Uso Programático**

```python
from examples.gpt4_assistant import GPT4AWSAssistant
import asyncio

async def main():
    assistant = GPT4AWSAssistant(
        openai_api_key="sk-..."
    )

    response = await assistant.chat(
        "Show me critical security findings"
    )
    print(response)

asyncio.run(main())
```

---

## 🎯 Casos de Uso

### **Caso 1: Dashboard Conversacional**

Criar um dashboard onde usuários podem perguntar sobre compliance em linguagem natural:

```python
# Integrar com Streamlit, Gradio, ou frontend web
assistant = ClaudeAWSAssistant(api_key=os.getenv("ANTHROPIC_API_KEY"))

user_question = "What's my security posture?"
answer = await assistant.chat(user_question)
display(answer)  # Mostrar no dashboard
```

### **Caso 2: Relatórios Executivos Automatizados**

Gerar relatórios executivos periodicamente:

```python
async def generate_executive_report():
    assistant = GPT4AWSAssistant(api_key=os.getenv("OPENAI_API_KEY"))

    report = await assistant.chat("""
    Generate a comprehensive executive report on the compliance
    status of account 846547320482. Include:
    1. Overall compliance score and trends
    2. Top 5 critical issues
    3. Recommended immediate actions
    4. 30-day roadmap
    """)

    # Salvar ou enviar por email
    save_report(report)
    send_email_to_executives(report)
```

### **Caso 3: Assistente de Remediação**

Guiar engenheiros na correção de problemas:

```python
async def remediation_assistant():
    assistant = ClaudeAWSAssistant(api_key=os.getenv("ANTHROPIC_API_KEY"))

    # Identificar problema
    response = await assistant.chat(
        "What's the most critical security issue right now?"
    )

    # Obter passos de remediação
    response = await assistant.chat(
        "How do I fix this? Provide step-by-step instructions."
    )

    return response
```

### **Caso 4: Monitoramento Proativo**

Monitorar continuamente e alertar sobre problemas:

```python
async def continuous_monitoring():
    assistant = GPT4AWSAssistant(api_key=os.getenv("OPENAI_API_KEY"))

    while True:
        # Verificar a cada hora
        response = await assistant.chat(
            "Check for any new critical security issues"
        )

        if "critical" in response.lower():
            send_alert(response)

        await asyncio.sleep(3600)  # 1 hora
```

---

## 🔧 Personalização

### **Customizar System Prompt (GPT-4)**

```python
assistant = GPT4AWSAssistant(openai_api_key="sk-...")

# Modificar o system message
assistant.messages[0]["content"] = """
You are a specialized AWS security auditor.
Focus on compliance with SOC2 and PCI-DSS.
Always provide remediation steps.
"""
```

### **Customizar Context (Claude)**

```python
assistant = ClaudeAWSAssistant(anthropic_api_key="sk-ant-...")

# Adicionar contexto específico
response = await assistant.chat("""
I'm preparing for a SOC2 audit next week.
Focus on SOC2 compliance issues.
What's my current status?
""")
```

### **Customizar MCP Config**

```python
from mcp.config import MCPConfig

custom_config = MCPConfig(
    guardian_api_url="http://production-api:8000/v1",
    guardian_api_key="prod-key-123",
    cache_ttl_minutes=60,  # Cache mais longo
    max_concurrent_requests=20  # Mais requisições paralelas
)

assistant = ClaudeAWSAssistant(
    anthropic_api_key="sk-ant-...",
    mcp_config=custom_config
)
```

---

## 🌐 **Exemplo 3: Gemini Pro Assistant**

### **Configuração**

```bash
# Configurar API key
export GOOGLE_API_KEY=AIza...

# Ou
export GEMINI_API_KEY=AIza...

# Obter sua API key em: https://makersuite.google.com/app/apikey

# Testar
poetry run python examples/gemini_assistant.py
```

### **Modo Interativo**

```bash
poetry run python examples/gemini_assistant.py
```

Exemplo de conversa:
```
💬 Você: Qual é a situação de compliance da conta 846547320482?
🔧 Gemini usando function: get_compliance_summary
🤖 Gemini:
A conta AWS 846547320482 possui um compliance score de 0.0...
```

### **Modo Automatizado**

```bash
poetry run python examples/gemini_assistant.py --auto
```

### **Modo Comparação**

```bash
# Compara dados reais do MCP com análise do Gemini
poetry run python examples/gemini_assistant.py --compare
```

### **Uso Programático**

```python
from examples.gemini_assistant import GeminiAWSAssistant
import asyncio

async def main():
    assistant = GeminiAWSAssistant(
        gemini_api_key="AIza..."
    )

    response = await assistant.send_message(
        "Quais são os problemas de segurança mais urgentes?"
    )
    print(response)

asyncio.run(main())
```

### **Vantagens do Gemini Pro**

- ✅ **Gratuito até 60 requisições/minuto**
- ✅ **Context window de 1M tokens** (maior do mercado)
- ✅ **Multimodal** (texto + imagens + vídeo)
- ✅ **Function calling nativo**
- ✅ **Baixa latência**
- ✅ **Excelente em português**

---

## 📊 Comparação Claude vs GPT-4 vs Gemini

| Aspecto | Claude 3+ | GPT-4 | Gemini Pro |
|---------|-----------|-------|------------|
| **API** | Anthropic Messages | OpenAI Chat | Google AI |
| **Tool Calling** | Native (tool_use) | Function Calling | Function Calling |
| **Context Window** | 200K tokens | 128K tokens | **1M tokens** 🏆 |
| **Velocidade** | Rápido | Moderado | **Muito Rápido** 🏆 |
| **Custo** | Médio | Médio-Alto | **Grátis*** 🏆 |
| **Multimodal** | ❌ Não | ❌ Não | ✅ **Sim** 🏆 |
| **Português** | Bom | Bom | **Excelente** 🏆 |
| **Recomendado para** | Análises longas | Code generation | **Protótipos, PT-BR** |

**Legenda**: *Grátis até 60 req/min no tier gratuito

**Recomendação**:
- 🚀 **Começando/Testes**: Use **Gemini Pro** (grátis, rápido, ótimo em PT-BR)
- 📊 **Análises Detalhadas**: Use **Claude** (200K context)
- 🎯 **Produção Crítica**: Use **GPT-4** (mais preciso)

---

## 🚨 Troubleshooting

### **Erro: "anthropic not installed"**

```bash
pip install anthropic
```

### **Erro: "openai not installed"**

```bash
pip install openai
```

### **Erro: "google-generativeai not installed"**

```bash
pip install google-generativeai
```

### **Erro: "API key not found"**

```bash
# Claude
export ANTHROPIC_API_KEY=sk-ant-...

# GPT-4
export OPENAI_API_KEY=sk-...

# Gemini Pro
export GOOGLE_API_KEY=AIza...
# Ou
export GEMINI_API_KEY=AIza...
```

### **Como obter API Keys gratuitas**

- **Gemini Pro (GRÁTIS)**: https://makersuite.google.com/app/apikey
  - 60 requisições/minuto
  - Não precisa cartão de crédito

- **Claude**: https://console.anthropic.com/ (trial de $5)
- **GPT-4**: https://platform.openai.com/ (trial de $5)

### **Erro: "MCP Server unhealthy"**

```bash
# Verificar se a API está rodando
curl http://localhost:8000/health

# Reiniciar containers se necessário
podman restart guardian-api-gateway-updated
```

### **Erro: "Maximum iterations reached"**

Reduza a complexidade da pergunta ou aumente `max_iterations`:

```python
response = await assistant.chat(
    "Simple question",
    max_iterations=10  # Padrão: 5
)
```

---

## 📚 Documentação Adicional

- **MCP Server**: `../MCP_USAGE_GUIDE.md`
- **Integração LLMs**: `../MCP_LLM_INTEGRATION_GUIDE.md`
- **Arquitetura MCP**: `../MCP_ARCHITECTURE_GUIDE.md`

---

## 🎉 Próximos Passos

1. ✅ Teste os exemplos interativos
2. ✅ Adapte para seu caso de uso
3. ✅ Integre com seu frontend/dashboard
4. ✅ Configure para produção
5. ✅ Monitore custos de API

**🚀 Agora você pode criar assistentes AWS inteligentes com qualquer LLM!**
