# 🏛️ Architecture & Shield - Narrativa Unificada

> Sincronização narrativa entre Project_Documentations e The_Sovereign_Codex

## Conceito Central

O Sovereign Shield representa a arquitetura defensiva do Guardian Agent - a
estrutura que protege os ativos digitais através de múltiplas camadas de segurança.

## Mapeamento de Volumes

| Volume Codex | Documentação Projeto | Conceito |
|--------------|---------------------|----------|
| Vol_03_Sovereign_Shield | 03_Architecture | Defense in Depth |

## Camadas de Defesa

### 1. Scanner Layer

Multi-cloud scanning através de:

- **AWS RA**: Amazon Web Services scanning (`src/guardian_agent/scanners/aws/`)
- **GCP Thoth**: Google Cloud Platform (`src/guardian_agent/scanners/gcp/`)
- **Azure Amon**: Microsoft Azure (`src/guardian_agent/scanners/azure/`)

### 2. Defense Layer

Sistema de defesa ativo:

- **Threat Detection**: Identificação de ameaças (`src/guardian_agent/defense/`)
- **Correlation**: Correlação de findings (`src/guardian_agent/defense/correlation.py`)
- **Response**: Resposta automática (`src/guardian_agent/defense/response.py`)

### 3. API Layer

Camada de interface:

- **REST API**: Endpoints RESTful (`src/guardian_agent/api/`)
- **GraphQL**: Interface GraphQL (`src/guardian_agent/api/graphql/`)
- **WebSocket**: Streaming em tempo real (`src/guardian_agent/api/ws/`)

## Cross-References

- Sovereign Codex: `The_Sovereign_Codex/Vol_03_Sovereign_Shield/`
- Project Docs: `Project_Documentations/03_Architecture/`
- Implementação: `src/guardian_agent/`

---

*Narrative Alignment for Architecture & Shield domain*
