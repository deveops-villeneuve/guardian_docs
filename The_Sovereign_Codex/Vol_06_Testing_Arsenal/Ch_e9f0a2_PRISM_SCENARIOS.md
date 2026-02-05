---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e9f0a2_PRISM_SCENARIOS"
original_path: "Project_Documentations/03_Testing/Mocks/prism/PRISM_SCENARIOS.md"
migration_date: "2026-01-31"
---

# Prism Scenarios

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/prism/PRISM_SCENARIOS.md`*

---

# 🎯 Prism Mock Scenarios

Este documento define os cenários de mock disponíveis para testes.

## Endpoints Mockados

### Authentication (`/auth/*`)

| Endpoint | Método | Cenário | Resposta |
|----------|--------|---------|----------|
| `/auth/device/code` | POST | Device Flow Start | `{ "device_code": "...", "user_code": "XXXX-YYYY" }` |
| `/auth/device/token` | POST | Poll Pending | `{ "error": "authorization_pending" }` |
| `/auth/device/token` | POST | Poll Success | `{ "access_token": "...", "token_type": "Bearer" }` |
| `/auth/status` | GET | Authenticated | `{ "authenticated": true, "email": "user@example.com" }` |

### Scans (`/scans/*`)

| Endpoint | Método | Cenário | Resposta |
|----------|--------|---------|----------|
| `/scans` | POST | Start Scan | `{ "job_id": "uuid", "status": "RUNNING" }` |
| `/scans/{id}` | GET | Scan Running | `{ "status": "RUNNING", "progress": 50 }` |
| `/scans/{id}` | GET | Scan Complete | `{ "status": "COMPLETED", "findings_count": 42 }` |
| `/scans/{id}` | GET | Not Found | `404 Not Found` |

### Findings (`/findings/*`)

| Endpoint | Método | Cenário | Resposta |
|----------|--------|---------|----------|
| `/findings` | GET | List All | Array de findings com severidade |
| `/findings?severity=CRITICAL` | GET | Filter Critical | Apenas findings CRITICAL |
| `/findings/{id}` | GET | Single Finding | Detalhes completos |

### Resources (`/resources/*`)

| Endpoint | Método | Cenário | Resposta |
|----------|--------|---------|----------|
| `/resources/ec2` | GET | List EC2 | Array de instâncias |
| `/resources/s3` | GET | List S3 | Array de buckets |
| `/resources/iam` | GET | List IAM | Array de users/roles |

## Exemplos de Resposta

### Scan Success
```json
{
  "job_id": "550e8400-e29b-41d4-a716-446655440000",
  "status": "COMPLETED",
  "started_at": "2025-12-27T04:00:00Z",
  "completed_at": "2025-12-27T04:05:00Z",
  "services_scanned": ["ec2", "s3", "iam"],
  "findings_count": 42,
  "compliance_score": 78.5
}
```

### Finding Critical
```json
{
  "id": "finding-001",
  "severity": "CRITICAL",
  "service": "s3",
  "resource_id": "my-bucket",
  "title": "Public S3 Bucket",
  "description": "Bucket is publicly accessible",
  "remediation": "Remove public access ACL"
}
```

## Configuração por Ambiente

| Ambiente | Porta | Comportamento |
|----------|-------|---------------|
| `dev` | 4010 | Respostas estáticas |
| `chaos` | 4011 | Erros aleatórios (--errors) |
| `slow` | 4012 | Latência simulada |
