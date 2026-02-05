---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_4dbfff_README"
original_path: "Project_Documentations/07_Components/API/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/API/README.md`*

---

# Guardian API

> **Status:** 🚧 Development | **Future Repo:** `guardian-security/guardian-api`

Definições centralizadas de API para o Guardian Agent Enterprise.

## Estrutura

```
guardian-api/
├── openapi/
│   ├── guardian-api.yaml      # Link simbólico para docs/api/openapi/
│   └── ...
├── proto/
│   ├── guardian/
│   │   ├── v1/
│   │   │   ├── scan.proto
│   │   │   ├── findings.proto
│   │   │   ├── decrees.proto
│   │   │   └── compliance.proto
│   │   └── common/
│   │       └── types.proto
│   └── buf.yaml
└── README.md
```

## OpenAPI

As especificações OpenAPI estão localizadas em `docs/api/openapi/` e são simlinkadas aqui para futura extração em repositório separado.

## Proto (Futuro)

Definições Protobuf para a gRPC API (ainda não implementadas).

## Uso

### Com guardian-sdk-python

```python
from guardian_sdk import GuardianClient

client = GuardianClient(api_key="...")
```

### Geração de Clientes

```bash
# OpenAPI (usando openapi-generator)
openapi-generator generate -i guardian-api.yaml -g python -o ./client

# gRPC (usando buf)
buf generate
```

## Sincronização

Este diretório serve como staging area para futuro repositório `guardian-api`.

Para migrar:

1. Copiar conteúdo para novo repositório
2. Atualizar referências no monorepo
3. Publicar como pacote independente
