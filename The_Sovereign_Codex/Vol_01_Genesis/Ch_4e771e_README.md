---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_4e771e_README"
original_path: "Project_Documentations/02_01_Zero_Day_Genesis/Sources/AWS_Isis/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/02_01_Zero_Day_Genesis/Sources/AWS_Isis/README.md`*

---

# 🌙 ISIS Mockups - Documentação Completa

> **"O Mundo Espelhado onde a AWS existe sem custos e sem riscos."**

---

## 📋 Índice

1. [O QUE é ISIS?](#o-que-é-isis)
2. [POR QUE usar ISIS?](#por-que-usar-isis)
3. [QUANDO usar ISIS?](#quando-usar-isis)
4. [ONDE está ISIS?](#onde-está-isis)
5. [COMO usar ISIS?](#como-usar-isis)

---

## O QUE é ISIS?

### Definição

**ISIS (Intelligence Security Infrastructure Simulation)** é o **Gêmeo Digital** da infraestrutura AWS. É um sistema de mockups que replica bit-a-bit as respostas das APIs AWS, permitindo:

- Simulação completa de todos os 415+ serviços AWS
- Testes sem custos reais
- Demonstrações offline
- Treino de agentes AI

### Componentes

```
┌─────────────────────────────────────────────────────────────────┐
│                      ISIS MIRROR WORLD                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   📂 16_Mockups_ISIS/              ← Schemas JSON estáticos     │
│   ├── ec2/ (958 operações)                                      │
│   ├── s3/ (126 operações)                                       │
│   ├── iam/ (219 operações)                                      │
│   └── ... (415 serviços)                                        │
│                                                                  │
│   🐍 isis_provider.py              ← Mock de boto3.Session      │
│   ├── IsisSession                                               │
│   ├── IsisClient                                                │
│   └── IsisResource                                              │
│                                                                  │
│   💾 MongoDB                       ← Runtime storage            │
│   └── account_DEMO-ISIS-001_state_categorized                   │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### Cobertura

| Métrica | Valor |
|---------|-------|
| **Serviços AWS** | 415 |
| **Operações** | 17,815+ |
| **Paginators** | 2,975 |
| **Waiters** | 316 |
| **Recursos no MongoDB** | 16,385 |

---

## POR QUE usar ISIS?

### Problema Resolvido

| Cenário | SEM ISIS | COM ISIS |
|---------|----------|----------|
| **Testes de Integração** | ❌ Custo AWS real | ✅ Gratuito |
| **Treino de Agentes AI** | ❌ $$$$ por hora | ✅ $0 |
| **Demos para Clientes** | ❌ Precisa conta AWS | ✅ Funciona offline |
| **Chaos Engineering** | ❌ Risco em produção | ✅ Ambiente seguro |
| **Validação de Remediação** | ❌ Impacto real | ✅ Dry-run simulado |
| **CI/CD Pipeline** | ❌ Dependência AWS | ✅ Autônomo |

### Benefícios Técnicos

1. **Isolamento Total**: Nenhuma chamada sai para a AWS real
2. **Reprodutibilidade**: Mesmos dados sempre = testes determinísticos
3. **Velocidade**: Respostas locais ~1ms vs 100-500ms AWS
4. **Cobertura**: 100% dos serviços, não só os principais
5. **Offline**: Funciona sem internet

### Classificação C6

ISIS alcança **C6-COMPLETE-FIDELITY**:

- ✅ 100% dos serviços AWS no botocore
- ✅ 100% das operações
- ✅ Paginators incluídos
- ✅ Waiters incluídos
- ✅ Schemas de input/output completos
- ✅ Códigos de erro mapeados

---

## QUANDO usar ISIS?

### Use ISIS Quando

| Situação | Recomendação |
|----------|--------------|
| Escrevendo **testes unitários** com boto3 | ✅ USE ISIS |
| Rodando **testes de integração** | ✅ USE ISIS |
| Fazendo **demo para cliente** | ✅ USE ISIS |
| Treinando **agentes AI** com recursos AWS | ✅ USE ISIS |
| Desenvolvendo **remediação automática** | ✅ USE ISIS |
| Validando **compliance rules** | ✅ USE ISIS |
| Pipeline **CI/CD** sem credenciais AWS | ✅ USE ISIS |
| **Chaos Engineering** e stress tests | ✅ USE ISIS |

### NÃO Use ISIS Quando

| Situação | Recomendação |
|----------|--------------|
| Operação em **produção real** | ❌ USE HORUS (Real) |
| Validando **credenciais AWS** | ❌ USE HORUS (Real) |
| Testando **latência real** AWS | ❌ USE HORUS (Real) |
| Auditoria de recursos **reais** | ❌ USE HORUS (Real) |

### Fluxo de Decisão

```
┌───────────────────────────────────────────────────────────────┐
│                 QUAL MODO USAR?                                │
├───────────────────────────────────────────────────────────────┤
│                                                                │
│  Precisa de dados REAIS da conta AWS?                         │
│      │                                                         │
│      ├── SIM → 🌞 HORUS (Produção Real)                       │
│      │                                                         │
│      └── NÃO → É para TESTE/DEMO/TREINO?                      │
│               │                                                │
│               ├── SIM → 🌙 ISIS (Mirror World)                │
│               │                                                │
│               └── NÃO → Pergunte novamente                    │
│                                                                │
└───────────────────────────────────────────────────────────────┘
```

---

## ONDE está ISIS?

### Localização dos Componentes

```
guardian_agent_enterprise/
│
├── Project_Documentations/
│   ├── 12_Schema_Horus_Protocol/   ← Fonte: AWS Real documentada
│   └── 16_Mockups_ISIS/            ← Espelho: Mockups para testes
│       ├── INDEX.md
│       ├── base_controller_mock.json
│       ├── base_resource_mock.json
│       ├── chaos_rules.json
│       ├── ec2/                    ← 958 operações EC2
│       │   ├── client/
│       │   │   ├── RunInstances.json
│       │   │   ├── DescribeInstances.json
│       │   │   └── ...
│       │   ├── paginators/
│       │   └── waiters/
│       ├── s3/                     ← 126 operações S3
│       ├── iam/                    ← 219 operações IAM
│       └── ... (415 serviços)
│
├── src/guardian_agent/
│   ├── demo/
│   │   └── isis_provider.py        ← Mock de boto3
│   └── utils/
│       └── session_manager.py      ← Roteador Real/Mock
│
└── utils/
    ├── extract_complete_aws.py     ← Extrai schemas do botocore
    ├── organize_isis_by_section.py ← Organiza JSONs
    └── load_isis_to_mongodb.py     ← Carrega para MongoDB
```

### Hierarquia de Verdade

```
🌐 AWS Real (Produção)
        ↓ fonte primária
📦 Botocore (SDK oficial Python)
   ~/.pyenv/versions/3.11.2/lib/python3.11/site-packages/botocore/data/
        ↓ extração
🌞 12_Schema_Horus_Protocol (Mundo Real documentado)
   Project_Documentations/12_Schema_Horus_Protocol/
        ↓ cópia
🌙 16_Mockups_ISIS (Mundo Espelhado)
   Project_Documentations/16_Mockups_ISIS/
        ↓ carregamento
💾 MongoDB (Runtime do ISIS)
   account_DEMO-ISIS-001_state_categorized
```

---

## COMO usar ISIS?

### 1. Pré-requisitos

```bash
# MongoDB rodando
podman start guardian-mongo
# ou
docker start mongodb-dev
```

### 2. Carregar Dados no MongoDB

```bash
python utils/load_isis_to_mongodb.py
```

### 3. Ativar Modo ISIS

**Opção A: Variável de Ambiente**

```bash
export GUARDIAN_DEMO_MODE=true
guardian-cli scan --services ec2,s3
```

**Opção B: Flag de Tier**

```bash
guardian-cli --tier demo scan
```

**Opção C: Profile**

```bash
guardian-cli --profile isis scan
```

### 4. Verificar Ativação

Log esperado:

```
🌙 ISIS DEMO MODE ACTIVATED: Entering the Isis World...
🌙 ISIS Mirror World: ec2.DescribeInstances
📊 EC2: 696 resources found
📊 S3: 23 resources found
```

### 5. Usar em Testes Python

```python
import os
os.environ["GUARDIAN_DEMO_MODE"] = "true"

from guardian_agent.utils.session_manager import SessionManager

sm = SessionManager()
print(f"Demo mode: {sm.is_demo_mode()}")  # True

client = sm.get_client("ec2")
response = client.describe_instances()  # Retorna dados do MongoDB
```

### 6. Regenerar Mockups (Atualizar botocore)

```bash
# 1. Atualizar botocore
pip install --upgrade botocore

# 2. Extrair schemas
python utils/extract_complete_aws.py

# 3. Organizar seções
python utils/organize_isis_by_section.py

# 4. Recarregar MongoDB
python utils/load_isis_to_mongodb.py
```

---

## 📊 Estrutura de Diretório por Serviço

Cada serviço em `16_Mockups_ISIS/` segue esta estrutura:

```
{service}/
├── INDEX.md              ← Resumo do serviço
├── INDEX.json            ← Metadados do serviço
├── client/               ← Operações da API
│   ├── {Operation1}.json
│   ├── {Operation2}.json
│   └── ...
├── paginators/           ← Configuração de paginação
│   └── INDEX.md
└── waiters/              ← Configuração de waiters
    └── INDEX.md
```

---

## 🔗 Referências

| Documento | Localização |
|-----------|-------------|
| ISIS Mirror World Wiki | `ISIS-Mirror-World.md` |
| ISIS Diagrams | `ISIS-Mirror-World-Diagrams.md` |
| Horus Protocol | `12_Schema_Horus_Protocol` |
| Session Manager | `src/guardian_agent/utils/session_manager.py` |
| ISIS Provider | `src/guardian_agent/demo/isis_provider.py` |

---

## 📈 Estatísticas

| Métrica | Valor |
|---------|-------|
| **Total de Diretórios** | 415+ serviços |
| **Arquivos .md** | ~1,222 |
| **Arquivos .json** | ~15,000+ |
| **Top 5 Serviços** | EC2 (958), SageMaker (480), Connect (420), IoT (340), Glue (292) |

---

> *"Onde o Sol de Horus ilumina a produção, a Lua de ISIS reflete o treino perfeito."* 🌙

*Última atualização: 2026-01-03*
