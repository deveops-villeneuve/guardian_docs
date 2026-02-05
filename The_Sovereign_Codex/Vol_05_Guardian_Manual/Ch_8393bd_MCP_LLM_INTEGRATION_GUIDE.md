---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_8393bd_MCP_LLM_INTEGRATION_GUIDE"
original_path: "Project_Documentations/09_Guides/MCP_LLM_INTEGRATION_GUIDE.md"
migration_date: "2026-01-31"
---

# Mcp Llm Integration Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MCP_LLM_INTEGRATION_GUIDE.md`*

---

# 🤖 MCP Server - Guia de Integração com LLMs

**Versão**: 3.5.5
**Status**: ✅ Pronto para Integração
**Última Atualização**: Outubro 2025

---

## 📋 **Índice**

1. [O que é MCP e por que usar com LLMs](#o-que-é-mcp)
2. [Arquiteturas de Integração](#arquiteturas-de-integração)
3. [Integração com Claude (Anthropic)](#integração-com-claude)
4. [Integração com OpenAI GPT-4](#integração-com-openai-gpt-4)
5. [Integração com Google Gemini Pro](#integração-com-google-gemini-pro)
6. [Integração com Modelos Open Source](#integração-com-modelos-open-source)
7. [Integração via LangChain](#integração-via-langchain)
8. [Integração via API REST](#integração-via-api-rest)
9. [Exemplos Práticos Completos](#exemplos-práticos-completos)

---

## 🎯 **O que é MCP e por que usar com LLMs**

### **Model Context Protocol (MCP)**

O MCP Server do Guardian Agent funciona como uma **camada de inteligência** entre seus LLMs e a infraestrutura AWS real, fornecendo:

- **Context Awareness**: Respostas adaptadas ao contexto da pergunta
- **Tool Calling**: 9 ferramentas prontas para uso por LLMs
- **Cache Inteligente**: Reduz custos e latência
- **Sumarização Automática**: Otimiza tokens enviados ao LLM

### **Por que integrar com LLMs?**

```
┌─────────────┐      ┌──────────────┐      ┌─────────────────┐      ┌──────────┐
│   Usuário   │─────▶│     LLM      │─────▶│   MCP Server    │─────▶│   AWS    │
│  (Pergunta) │      │ (Claude/GPT) │      │ (9 Tools + AI)  │      │ (Real)   │
└─────────────┘      └──────────────┘      └─────────────────┘      └──────────┘
                            │                       │
                            │                       │
                            ▼                       ▼
                    "Qual é minha        "Análise contextualizada
                     situação de          com compliance scores,
                     segurança?"          findings e recomendações"
```

**Benefícios**:
- ✅ Conversas naturais sobre compliance AWS
- ✅ Análise inteligente de segurança
- ✅ Recomendações automáticas
- ✅ Dashboards conversacionais
- ✅ Relatórios sob demanda

---

## 🏗️ **Arquiteturas de Integração**

### **Arquitetura 1: Tool Calling Nativo (Recomendado)**

LLMs como Claude e GPT-4 suportam **tool calling nativo**:

```python
# O LLM decide quando chamar as ferramentas MCP
Usuario: "Quais são meus problemas críticos de segurança?"

LLM (internamente):
  └─> Chama: mcp_server.get_findings_with_context(
        account_id="846547320482",
        severity="CRITICAL",
        query_context="Quais são meus problemas críticos de segurança?"
      )
  └─> Recebe dados contextualizados
  └─> Gera resposta humanizada

Resposta: "Encontrei 5 problemas críticos em sua conta AWS..."
```

### **Arquitetura 2: Wrapper Python**

Criar uma classe wrapper que gerencia LLM + MCP:

```python
class IntelligentAWSAssistant:
    def __init__(self):
        self.llm = Claude()  # ou GPT-4
        self.mcp = GuardianAgentMCPServer()

    async def ask(self, question: str):
        # LLM + MCP trabalhando juntos
        context = await self.mcp.get_relevant_data(question)
        response = await self.llm.generate(question, context)
        return response
```

### **Arquitetura 3: API REST Gateway**

Expor MCP via API REST para qualquer cliente:

```
┌──────────┐      ┌─────────────┐      ┌──────────────┐
│ Frontend │─────▶│  REST API   │─────▶│  MCP Server  │
│  (Chat)  │      │  Gateway    │      │  + LLM       │
└──────────┘      └─────────────┘      └──────────────┘
```

---

## 🤖 **Integração com Claude (Anthropic)**

### **Método 1: Tool Calling Nativo (Claude 3+)**

```python
import asyncio
from anthropic import Anthropic
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

# Definir tools para o Claude
CLAUDE_TOOLS = [
    {
        "name": "get_compliance_summary",
        "description": "Get AWS compliance summary for an account",
        "input_schema": {
            "type": "object",
            "properties": {
                "account_id": {"type": "string", "description": "AWS Account ID"},
                "framework": {
                    "type": "string",
                    "enum": ["cis", "soc2", "pci-dss", "multi"],
                    "description": "Compliance framework"
                }
            },
            "required": ["account_id"]
        }
    },
    {
        "name": "get_findings",
        "description": "Get security findings for an AWS account",
        "input_schema": {
            "type": "object",
            "properties": {
                "account_id": {"type": "string"},
                "severity": {
                    "type": "string",
                    "enum": ["CRITICAL", "HIGH", "MEDIUM", "LOW"]
                },
                "limit": {"type": "integer", "default": 50}
            },
            "required": ["account_id"]
        }
    },
    {
        "name": "scan_aws_resources",
        "description": "Start an AWS security scan",
        "input_schema": {
            "type": "object",
            "properties": {
                "account_id": {"type": "string"},
                "services": {
                    "type": "array",
                    "items": {"type": "string"},
                    "description": "AWS services to scan (ec2, s3, iam, etc.)"
                }
            },
            "required": ["account_id", "services"]
        }
    }
]


class ClaudeAWSAssistant:
    """Assistente AWS inteligente usando Claude + MCP Server"""

    def __init__(self, anthropic_api_key: str):
        self.client = Anthropic(api_key=anthropic_api_key)
        self.mcp_config = MCPConfig(
            guardian_api_url="http://localhost:8000/v1",
            guardian_api_key="local-api-key-1"
        )
        self.conversation_history = []

    async def chat(self, user_message: str) -> str:
        """
        Conversa com o usuário sobre AWS compliance

        Args:
            user_message: Mensagem do usuário

        Returns:
            Resposta do Claude com dados reais do MCP
        """
        # Adicionar mensagem do usuário
        self.conversation_history.append({
            "role": "user",
            "content": user_message
        })

        async with GuardianAgentMCPServer(self.mcp_config) as mcp_server:
            # Loop de conversação com tool calling
            while True:
                # Claude decide se precisa chamar tools
                response = self.client.messages.create(
                    model="claude-3-5-sonnet-20241022",
                    max_tokens=4096,
                    tools=CLAUDE_TOOLS,
                    messages=self.conversation_history
                )

                # Se Claude retornou uma resposta final
                if response.stop_reason == "end_turn":
                    assistant_message = response.content[0].text
                    self.conversation_history.append({
                        "role": "assistant",
                        "content": assistant_message
                    })
                    return assistant_message

                # Se Claude quer usar uma tool
                if response.stop_reason == "tool_use":
                    # Processar cada tool call
                    tool_results = []

                    for content_block in response.content:
                        if content_block.type == "tool_use":
                            tool_name = content_block.name
                            tool_input = content_block.input

                            # Executar a tool no MCP Server
                            result = await self._execute_tool(
                                mcp_server, tool_name, tool_input
                            )

                            tool_results.append({
                                "type": "tool_result",
                                "tool_use_id": content_block.id,
                                "content": str(result)
                            })

                    # Adicionar resposta do assistente e resultados das tools
                    self.conversation_history.append({
                        "role": "assistant",
                        "content": response.content
                    })
                    self.conversation_history.append({
                        "role": "user",
                        "content": tool_results
                    })

    async def _execute_tool(
        self,
        mcp_server: GuardianAgentMCPServer,
        tool_name: str,
        tool_input: dict
    ) -> dict:
        """Executa uma tool do MCP Server"""

        if tool_name == "get_compliance_summary":
            return await mcp_server.get_compliance_summary_with_context(
                account_id=tool_input["account_id"],
                framework=tool_input.get("framework", "multi"),
                query_context="Provide executive summary"
            )

        elif tool_name == "get_findings":
            return await mcp_server.get_findings_with_context(
                account_id=tool_input["account_id"],
                severity=tool_input.get("severity"),
                limit=tool_input.get("limit", 50),
                query_context="Show critical security issues"
            )

        elif tool_name == "scan_aws_resources":
            return await mcp_server.scan_aws_resources(
                account_id=tool_input["account_id"],
                services=tool_input["services"]
            )

        return {"error": f"Unknown tool: {tool_name}"}


# Exemplo de uso
async def main():
    assistant = ClaudeAWSAssistant(
        anthropic_api_key="sk-ant-..."  # Sua API key
    )

    # Conversa natural sobre AWS
    response = await assistant.chat(
        "Qual é a situação de compliance da minha conta AWS 846547320482?"
    )
    print(response)

    # Continuar a conversa
    response = await assistant.chat(
        "Quais são os problemas críticos que preciso resolver primeiro?"
    )
    print(response)

    # Pedir para fazer um scan
    response = await assistant.chat(
        "Faça um scan completo de EC2 e S3 agora"
    )
    print(response)


if __name__ == "__main__":
    asyncio.run(main())
```

---

## 🔮 **Integração com OpenAI GPT-4**

### **Método: Function Calling (GPT-4)**

```python
import asyncio
from openai import AsyncOpenAI
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

# Definir functions para o GPT-4
GPT4_FUNCTIONS = [
    {
        "type": "function",
        "function": {
            "name": "get_compliance_summary",
            "description": "Get AWS compliance summary with scores and critical issues",
            "parameters": {
                "type": "object",
                "properties": {
                    "account_id": {
                        "type": "string",
                        "description": "The AWS account ID"
                    },
                    "framework": {
                        "type": "string",
                        "enum": ["cis", "soc2", "pci-dss", "multi"],
                        "description": "Compliance framework to check"
                    }
                },
                "required": ["account_id"]
            }
        }
    },
    {
        "type": "function",
        "function": {
            "name": "get_findings",
            "description": "Get security findings for AWS account",
            "parameters": {
                "type": "object",
                "properties": {
                    "account_id": {"type": "string"},
                    "severity": {
                        "type": "string",
                        "enum": ["CRITICAL", "HIGH", "MEDIUM", "LOW"]
                    },
                    "limit": {"type": "integer"}
                },
                "required": ["account_id"]
            }
        }
    }
]


class GPT4AWSAssistant:
    """Assistente AWS inteligente usando GPT-4 + MCP Server"""

    def __init__(self, openai_api_key: str):
        self.client = AsyncOpenAI(api_key=openai_api_key)
        self.mcp_config = MCPConfig(
            guardian_api_url="http://localhost:8000/v1",
            guardian_api_key="local-api-key-1"
        )
        self.messages = [
            {
                "role": "system",
                "content": """You are an AWS security and compliance expert assistant.
                You have access to real-time AWS compliance data and security findings.
                Provide clear, actionable recommendations based on the data."""
            }
        ]

    async def chat(self, user_message: str) -> str:
        """Conversa com GPT-4 sobre AWS compliance"""

        # Adicionar mensagem do usuário
        self.messages.append({
            "role": "user",
            "content": user_message
        })

        async with GuardianAgentMCPServer(self.mcp_config) as mcp_server:
            # Loop de conversação com function calling
            while True:
                response = await self.client.chat.completions.create(
                    model="gpt-4-turbo-preview",
                    messages=self.messages,
                    tools=GPT4_FUNCTIONS,
                    tool_choice="auto"
                )

                response_message = response.choices[0].message

                # Se GPT-4 retornou resposta final
                if not response_message.tool_calls:
                    self.messages.append(response_message)
                    return response_message.content

                # Se GPT-4 quer usar functions
                self.messages.append(response_message)

                for tool_call in response_message.tool_calls:
                    function_name = tool_call.function.name
                    function_args = eval(tool_call.function.arguments)

                    # Executar function no MCP
                    result = await self._execute_function(
                        mcp_server, function_name, function_args
                    )

                    # Adicionar resultado
                    self.messages.append({
                        "tool_call_id": tool_call.id,
                        "role": "tool",
                        "name": function_name,
                        "content": str(result)
                    })

    async def _execute_function(self, mcp_server, name, args):
        """Executa function do MCP Server"""

        if name == "get_compliance_summary":
            return await mcp_server.get_compliance_summary_with_context(
                account_id=args["account_id"],
                framework=args.get("framework", "multi"),
                query_context="Provide compliance overview"
            )

        elif name == "get_findings":
            return await mcp_server.get_findings_with_context(
                account_id=args["account_id"],
                severity=args.get("severity"),
                limit=args.get("limit", 50),
                query_context="Show security findings"
            )

        return {"error": f"Unknown function: {name}"}


# Exemplo de uso
async def main():
    assistant = GPT4AWSAssistant(openai_api_key="sk-...")

    response = await assistant.chat(
        "What's the compliance status of account 846547320482?"
    )
    print(response)


if __name__ == "__main__":
    asyncio.run(main())
```

---

## 🌐 **Integração com Google Gemini Pro**

### **Por que usar Gemini Pro?**

- ✅ **GRÁTIS** até 60 requisições/minuto
- ✅ **1 milhão de tokens** de context window (maior do mercado)
- ✅ **Multimodal** (texto + imagens + vídeo + áudio)
- ✅ **Function calling** nativo
- ✅ **Excelente em português**
- ✅ **Baixa latência**
- ✅ Não precisa cartão de crédito

### **Configuração Inicial**

```bash
# 1. Instalar biblioteca
pip install google-generativeai

# 2. Obter API key GRÁTIS
# Acesse: https://makersuite.google.com/app/apikey
# Não precisa cartão de crédito!

# 3. Configurar API key
export GOOGLE_API_KEY=AIza...
```

### **Exemplo Completo**

```python
import asyncio
import google.generativeai as genai
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig

# Definir tools para o Gemini
GEMINI_TOOLS = [
    {
        "name": "get_compliance_summary",
        "description": "Get AWS compliance summary with scores and issues",
        "parameters": {
            "type": "object",
            "properties": {
                "account_id": {
                    "type": "string",
                    "description": "AWS Account ID"
                },
                "framework": {
                    "type": "string",
                    "enum": ["cis", "soc2", "pci-dss", "multi"]
                }
            },
            "required": ["account_id"]
        }
    }
]


class GeminiAWSAssistant:
    def __init__(self, api_key: str):
        genai.configure(api_key=api_key)

        # Criar modelo com function calling
        self.model = genai.GenerativeModel(
            model_name='gemini-1.5-pro-latest',
            tools=GEMINI_TOOLS
        )

        self.chat = self.model.start_chat()
        self.mcp_config = MCPConfig()

    async def send_message(self, message: str):
        async with GuardianAgentMCPServer(self.mcp_config) as mcp:
            # Enviar mensagem
            response = self.chat.send_message(message)

            # Processar function calls
            for part in response.parts:
                if hasattr(part, 'function_call') and part.function_call:
                    function_name = part.function_call.name
                    function_args = dict(part.function_call.args)

                    # Executar function no MCP
                    if function_name == "get_compliance_summary":
                        result = await mcp.get_compliance_summary_with_context(
                            account_id=function_args["account_id"],
                            framework=function_args.get("framework", "multi"),
                            query_context="Executive summary"
                        )

                        # Enviar resultado de volta para o Gemini
                        function_response = genai.protos.Part(
                            function_response=genai.protos.FunctionResponse(
                                name=function_name,
                                response={"result": result}
                            )
                        )

                        response = self.chat.send_message([function_response])

            return response.text


# Usar o assistente
async def main():
    assistant = GeminiAWSAssistant(api_key="AIza...")

    # Conversa natural
    response = await assistant.send_message(
        "Qual é o compliance score da conta 846547320482?"
    )
    print(response)

    # Continuar conversa
    response = await assistant.send_message(
        "Quais são os problemas mais críticos?"
    )
    print(response)


if __name__ == "__main__":
    asyncio.run(main())
```

### **Exemplo Interativo Completo**

```bash
# Usar o exemplo pronto
poetry run python examples/gemini_assistant.py

# Modo automatizado
poetry run python examples/gemini_assistant.py --auto

# Modo comparação (MCP + Gemini)
poetry run python examples/gemini_assistant.py --compare
```

### **Vantagens do Gemini Pro para Compliance AWS**

1. **Context Window Massivo (1M tokens)**
   - Analise toda a infraestrutura de uma vez
   - Inclua múltiplos relatórios de compliance
   - Histórico completo de conversação

2. **Grátis e Rápido**
   - 60 req/min sem custo
   - Resposta em < 2 segundos
   - Perfeito para protótipos

3. **Excelente em Português**
   - Entende nuances do PT-BR
   - Respostas naturais e claras
   - Ideal para equipes brasileiras

4. **Multimodal (Futuro)**
   - Analise screenshots de consoles AWS
   - Diagrams de arquitetura
   - Gráficos de compliance

---

## 🌐 **Integração via LangChain**

```python
from langchain.tools import Tool
from langchain.agents import initialize_agent, AgentType
from langchain.chat_models import ChatOpenAI
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig
import asyncio


class MCPLangChainTools:
    """Wrapper para usar MCP Server como LangChain Tools"""

    def __init__(self):
        self.mcp_config = MCPConfig(
            guardian_api_url="http://localhost:8000/v1",
            guardian_api_key="local-api-key-1"
        )

    async def get_compliance(self, account_id: str, framework: str = "multi"):
        """Get AWS compliance summary"""
        async with GuardianAgentMCPServer(self.mcp_config) as mcp:
            return await mcp.get_compliance_summary_with_context(
                account_id=account_id,
                framework=framework,
                query_context="Provide compliance summary"
            )

    async def get_findings(self, account_id: str, severity: str = "CRITICAL"):
        """Get security findings"""
        async with GuardianAgentMCPServer(self.mcp_config) as mcp:
            return await mcp.get_findings_with_context(
                account_id=account_id,
                severity=severity,
                query_context="Show security findings"
            )

    def to_langchain_tools(self):
        """Convert to LangChain Tools"""
        return [
            Tool(
                name="AWS_Compliance_Check",
                func=lambda x: asyncio.run(self.get_compliance(x)),
                description="Get AWS compliance summary. Input: account_id"
            ),
            Tool(
                name="AWS_Security_Findings",
                func=lambda x: asyncio.run(self.get_findings(x)),
                description="Get AWS security findings. Input: account_id"
            )
        ]


# Usar com LangChain Agent
def main():
    mcp_tools = MCPLangChainTools()
    tools = mcp_tools.to_langchain_tools()

    llm = ChatOpenAI(model="gpt-4", temperature=0)
    agent = initialize_agent(
        tools=tools,
        llm=llm,
        agent=AgentType.ZERO_SHOT_REACT_DESCRIPTION,
        verbose=True
    )

    # Perguntar sobre compliance
    response = agent.run(
        "What's the compliance status of AWS account 846547320482?"
    )
    print(response)


if __name__ == "__main__":
    main()
```

---

## 🚀 **Integração via API REST**

### **Criar API Gateway para MCP + LLM**

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig
from anthropic import Anthropic
import asyncio

app = FastAPI(title="Guardian Agent LLM API")

# Configurações
mcp_config = MCPConfig(
    guardian_api_url="http://localhost:8000/v1",
    guardian_api_key="local-api-key-1"
)
claude_client = Anthropic(api_key="sk-ant-...")


class ChatRequest(BaseModel):
    message: str
    account_id: str
    conversation_id: str = None


class ChatResponse(BaseModel):
    response: str
    conversation_id: str
    tools_used: list


@app.post("/chat", response_model=ChatResponse)
async def chat_with_aws_assistant(request: ChatRequest):
    """
    Endpoint para chat com assistente AWS usando Claude + MCP
    """
    try:
        async with GuardianAgentMCPServer(mcp_config) as mcp_server:
            # Buscar contexto relevante
            if "compliance" in request.message.lower():
                context = await mcp_server.get_compliance_summary_with_context(
                    account_id=request.account_id,
                    query_context=request.message
                )
            elif "finding" in request.message.lower() or "security" in request.message.lower():
                context = await mcp_server.get_findings_with_context(
                    account_id=request.account_id,
                    query_context=request.message
                )
            else:
                context = await mcp_server.health_check()

            # Enviar para Claude com contexto
            response = claude_client.messages.create(
                model="claude-3-5-sonnet-20241022",
                max_tokens=2048,
                messages=[{
                    "role": "user",
                    "content": f"""Context from AWS account {request.account_id}:
                    {context}

                    User question: {request.message}

                    Provide a clear, helpful answer based on the context."""
                }]
            )

            return ChatResponse(
                response=response.content[0].text,
                conversation_id=request.conversation_id or "new",
                tools_used=["mcp_server", "claude"]
            )

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@app.get("/health")
async def health_check():
    """Health check endpoint"""
    async with GuardianAgentMCPServer(mcp_config) as mcp:
        return await mcp.health_check()


# Executar
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8001)
```

### **Cliente Frontend (JavaScript)**

```javascript
// Usar a API do browser/frontend
async function askAWSAssistant(message, accountId) {
    const response = await fetch('http://localhost:8001/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            message: message,
            account_id: accountId
        })
    });

    const data = await response.json();
    return data.response;
}

// Exemplo de uso
const answer = await askAWSAssistant(
    "What are my critical security issues?",
    "846547320482"
);
console.log(answer);
```

---

## 📚 **Exemplos Práticos Completos**

### **Exemplo 1: Dashboard Conversacional**

```python
# dashboard_conversacional.py
import asyncio
from anthropic import Anthropic
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig


async def aws_dashboard_bot():
    """Bot de dashboard conversacional para AWS"""

    claude = Anthropic(api_key="sk-ant-...")
    mcp_config = MCPConfig(
        guardian_api_url="http://localhost:8000/v1",
        guardian_api_key="local-api-key-1"
    )

    account_id = "846547320482"

    print("🤖 AWS Compliance Assistant")
    print("=" * 50)

    async with GuardianAgentMCPServer(mcp_config) as mcp:
        while True:
            # Input do usuário
            user_question = input("\n💬 Você: ")
            if user_question.lower() in ["exit", "quit", "sair"]:
                break

            # Buscar dados relevantes do MCP
            compliance = await mcp.get_compliance_summary_with_context(
                account_id=account_id,
                query_context=user_question
            )

            findings = await mcp.get_findings_with_context(
                account_id=account_id,
                severity="CRITICAL",
                limit=10,
                query_context=user_question
            )

            # Enviar para Claude
            response = claude.messages.create(
                model="claude-3-5-sonnet-20241022",
                max_tokens=1024,
                messages=[{
                    "role": "user",
                    "content": f"""
                    AWS Account: {account_id}

                    Compliance Data:
                    {compliance}

                    Critical Findings:
                    {findings}

                    User Question: {user_question}

                    Provide a clear, actionable answer with specific recommendations.
                    """
                }]
            )

            print(f"\n🤖 Assistant: {response.content[0].text}")


if __name__ == "__main__":
    asyncio.run(aws_dashboard_bot())
```

### **Exemplo 2: Relatório Executivo Automático**

```python
# relatorio_executivo.py
import asyncio
from mcp.server import GuardianAgentMCPServer
from mcp.config import MCPConfig
from anthropic import Anthropic


async def generate_executive_report(account_id: str):
    """Gera relatório executivo automático usando Claude + MCP"""

    claude = Anthropic(api_key="sk-ant-...")
    mcp_config = MCPConfig(
        guardian_api_url="http://localhost:8000/v1",
        guardian_api_key="local-api-key-1"
    )

    async with GuardianAgentMCPServer(mcp_config) as mcp:
        # Buscar todos os dados necessários
        compliance = await mcp.get_compliance_summary_with_context(
            account_id=account_id,
            framework="multi",
            query_context="Executive summary for board meeting"
        )

        critical_findings = await mcp.get_findings_with_context(
            account_id=account_id,
            severity="CRITICAL",
            query_context="Top 10 critical issues for executives"
        )

        account_state = await mcp.get_account_state(
            account_id=account_id,
            latest_only=True
        )

        # Gerar relatório com Claude
        response = claude.messages.create(
            model="claude-3-5-sonnet-20241022",
            max_tokens=4096,
            messages=[{
                "role": "user",
                "content": f"""
                Generate an executive compliance report for AWS account {account_id}.

                Data:
                - Compliance: {compliance}
                - Critical Issues: {critical_findings}
                - Account State: {account_state}

                Format the report with:
                1. Executive Summary (3-4 bullets)
                2. Compliance Score & Trends
                3. Top 5 Critical Issues
                4. Immediate Actions Required
                5. 30-day Roadmap

                Use clear, business-oriented language suitable for C-level executives.
                """
            }]
        )

        return response.content[0].text


async def main():
    report = await generate_executive_report("846547320482")

    # Salvar relatório
    with open("executive_compliance_report.md", "w") as f:
        f.write(report)

    print("✅ Relatório executivo gerado: executive_compliance_report.md")
    print("\n" + report)


if __name__ == "__main__":
    asyncio.run(main())
```

---

## 🎯 **Resumo de Integrações**

| LLM/Framework | Método | Complexidade | Recomendado |
|---------------|--------|--------------|-------------|
| **Claude 3+** | Tool Calling Nativo | ⭐⭐ Médio | ✅ Sim |
| **GPT-4** | Function Calling | ⭐⭐ Médio | ✅ Sim |
| **LangChain** | Custom Tools | ⭐⭐⭐ Alto | ⚠️ Para apps complexos |
| **API REST** | FastAPI Gateway | ⭐ Fácil | ✅ Para frontends |
| **Open Source** | Custom Wrapper | ⭐⭐⭐ Alto | ⚠️ Avançado |

---

## 🚀 **Próximos Passos**

1. **Escolha seu LLM**: Claude, GPT-4, ou Open Source
2. **Use os exemplos**: Copie e adapte os códigos acima
3. **Teste localmente**: Execute os exemplos com sua API key
4. **Customize**: Adapte para suas necessidades específicas
5. **Deploy**: Coloque em produção com monitoramento

---

## 📞 **Suporte**

- **Documentação MCP**: `MCP_USAGE_GUIDE.md`
- **Exemplos Completos**: `examples/mcp_client_test.py`
- **Arquitetura**: `MCP_ARCHITECTURE_GUIDE.md`

**🎉 Agora você pode criar assistentes AWS inteligentes com qualquer LLM!**
