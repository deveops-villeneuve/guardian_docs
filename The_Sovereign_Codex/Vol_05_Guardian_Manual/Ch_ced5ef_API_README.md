---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_ced5ef_API_README"
original_path: "Project_Documentations/09_Guides/API_README.md"
migration_date: "2026-01-31"
---

# Api Readme

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/API_README.md`*

---

# Guardian Agent - API Documentation

> Documentação da API REST e gRPC do Guardian Agent Enterprise.

## 📂 Estrutura

```
api/
├── openapi/
│   ├── guardian-api.yaml       # Spec principal OpenAPI 3.0
│   ├── components/             # Schemas, responses, parameters
│   └── paths/                  # Endpoints por domínio
└── postman/
    └── Guardian.postman.json   # Collection Postman
```

## 🚀 Swagger UI

Para visualizar a documentação interativa:

```bash
# Usando Docker
docker run -p 8080:8080 -e SWAGGER_JSON=/api/guardian-api.yaml \
  -v $(pwd)/openapi:/api swaggerapi/swagger-ui

# Acesse: http://localhost:8080
```

## 📋 Endpoints Principais

| Endpoint | Método | Descrição |
|----------|--------|-----------|
| `/v1/scan` | POST | Iniciar scan |
| `/v1/scan/{id}` | GET | Status do scan |
| `/v1/findings` | GET | Listar findings |
| `/v1/decrees` | GET | Listar decretos |
| `/v1/decrees/evaluate` | POST | Avaliar recurso |
| `/v1/compliance/summary` | GET | Resumo compliance |
| `/v1/reports/generate` | POST | Gerar relatório |

## 🔐 Autenticação

Todas as requisições requerem header `X-API-Key`:

```bash
curl -H "X-API-Key: your-api-key" \
  http://localhost:8000/v1/findings
```
