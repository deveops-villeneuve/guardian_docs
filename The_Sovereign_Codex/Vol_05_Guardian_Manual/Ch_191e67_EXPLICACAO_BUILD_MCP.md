---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_191e67_EXPLICACAO_BUILD_MCP"
original_path: "Project_Documentations/09_Guides/EXPLICACAO_BUILD_MCP.md"
migration_date: "2026-01-31"
---

# Explicacao Build Mcp

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/EXPLICACAO_BUILD_MCP.md`*

---

# 🔍 Explicação: Onde Estava Rodando?

## ❓ Sua Pergunta
> "onde esta rodando? qual container?"

## ✅ Resposta

### **NÃO era um container rodando!**

O que você viu no terminal era o **PROCESSO DE BUILD** da imagem Docker do MCP Server.

---

## 📊 Diferença Importante

### **1. BUILD (Criação da Imagem)**
```
STEP 1/14: FROM python:3.11-slim
STEP 2/14: LABEL maintainer="Guardian Agent..."
...
Installing dependencies from lock file
  • Installing pyasn1 (0.6.1)
  • Installing torch (...)
  • Installing scikit-learn (...)
```

**O que é**: Processo de **construção** da imagem Docker
**Onde roda**: No **HOST** (sua máquina)
**Quanto tempo demora**: 10-15 minutos
**Resultado**: Uma **imagem** (não um container)

### **2. CONTAINER (Executando a Imagem)**
```
CONTAINER ID  IMAGE       COMMAND     STATUS
ac2c955b      redis:7     redis-srv   Up 40 hours
9075d40e      guardian    uvicorn     Up 19 hours
```

**O que é**: Processo **rodando** a partir de uma imagem
**Onde roda**: **Isolado** em container
**Quanto tempo demora**: Segundos para iniciar
**Resultado**: Aplicação **rodando**

---

## 🏗️ O Que Estava Acontecendo

### **Build do Dockerfile.mcp**

```bash
podman build -f docker/Dockerfile.mcp -t guardian-mcp-server:latest .
```

**Etapas**:
1. ✅ Download da imagem base (python:3.11-slim)
2. ✅ Instalação do Poetry
3. 🔄 Instalação das dependências Python ← **AQUI QUE VOCÊ VIU**
   - numpy
   - torch (GRANDE - 800MB+)
   - xgboost
   - scikit-learn
   - pandas
   - mlflow
   - E mais 120+ pacotes...
4. ❌ Build foi interrompido (não terminou)

---

## 📦 Containers que ESTÃO Rodando

```bash
podman ps
```

| Container | Imagem | Status | Porta |
|-----------|--------|--------|-------|
| `guardian-api-gateway-updated` | api_guardian | Up 19h | 8000 |
| `guardian-redis` | redis:7 | Up 40h | 6379 |
| `guardian-celery-worker` | api_guardian | Up 40h | - |
| `guardian-flower` | api_guardian | Up 40h | 5555 |

**❌ MCP Server**: NÃO está em container (build não terminou)
**✅ MCP Server**: Funciona no HOST (sem container)

---

## 🎯 Por Que o Build Demora Tanto?

### **Dependências Pesadas**

```python
# Dependências ML/AI do Guardian Agent
torch         # ~800MB
xgboost       # ~200MB
scikit-learn  # ~100MB
numpy         # ~50MB
pandas        # ~100MB
mlflow        # ~150MB
...
# Total: ~2GB+ de dependências
```

**Tempo estimado**:
- Download: 5-7 minutos
- Compilação: 3-5 minutos
- **Total**: 10-15 minutos

---

## ✅ Solução Atual

### **Opção A: Usar no Host (RÁPIDO)**
```bash
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise
source .venv/bin/activate
python test_gemini_quick.py
```

**✅ Pronto para usar AGORA!**

### **Opção B: Deixar Build Rodando**
```bash
# Em um terminal separado, deixar rodando
podman build -f docker/Dockerfile.mcp -t guardian-mcp-server:latest .

# Vai demorar 10-15 minutos
# Quando terminar, você terá a imagem:
# localhost/guardian-mcp-server:latest
```

---

## 🔍 Como Saber Se Build Terminou?

### **Verificar imagens**
```bash
podman images | grep mcp
```

**Se aparecer**:
```
localhost/guardian-mcp-server  latest  abc123...  2 min ago  2GB
```
✅ **Build completo!**

**Se NÃO aparecer**:
⏳ Build ainda rodando ou falhou

### **Verificar processos**
```bash
ps aux | grep "podman build"
```

**Se retornar processo**:
⏳ Build ainda rodando

**Se NÃO retornar**:
❌ Build terminou (sucesso ou falha)

---

## 📊 Resumo Visual

```
┌─────────────────────────────────────────────────────┐
│                  SUA SITUAÇÃO ATUAL                 │
├─────────────────────────────────────────────────────┤
│                                                      │
│  🏗️  BUILD (não é container)                        │
│  ❌ Foi interrompido                                 │
│  ⏳ Demora 10-15 min                                 │
│                                                      │
│  📦 CONTAINERS RODANDO                               │
│  ✅ guardian-api-gateway (8000)                      │
│  ✅ guardian-redis (6379)                            │
│  ✅ guardian-celery-worker                           │
│  ✅ guardian-flower (5555)                           │
│                                                      │
│  🚀 MCP SERVER                                       │
│  ✅ Funciona no HOST (.venv)                         │
│  ❌ NÃO está em container                            │
│  ✅ Pronto para usar AGORA!                          │
│                                                      │
└─────────────────────────────────────────────────────┘
```

---

## 🎯 Recomendação Final

### **Para USAR AGORA**:
```bash
# MCP Server no host (0 segundos para começar)
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise
source .venv/bin/activate
export GOOGLE_API_KEY=AIzaSyBdLLk_nt5HWdknqYdKpYj8MAx5JJ81a5E
python examples/gemini_assistant.py
```

### **Para TER CONTAINER** (opcional):
```bash
# Deixar rodando em background (10-15 min)
nohup podman build -f docker/Dockerfile.mcp -t guardian-mcp-server:latest . > build_mcp.log 2>&1 &

# Verificar progresso
tail -f build_mcp.log
```

---

## 🎉 Conclusão

**O que você viu** = Build de imagem (NÃO é container)
**Onde estava rodando** = No HOST (processo de build)
**Status atual** = Build não terminou
**O que fazer** = Usar MCP Server no host (já funciona!)

**Container é OPCIONAL para desenvolvimento!** ✅
