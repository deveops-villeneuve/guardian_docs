---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_53a6be_DATA_SEEDING_STRATEGY"
original_path: "Project_Documentations/03_Testing/Mocks/osiris/DATA_SEEDING_STRATEGY.md"
migration_date: "2026-01-31"
---

# Data Seeding Strategy

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/osiris/DATA_SEEDING_STRATEGY.md`*

---

# 🌱 Estratégia de Semeadura de Dados (Demo Tier)

> O Rito de Seeding para a "Ilusão Perfeita"

## Filosofia

A **Ilusão Perfeita** é alcançada quando o oficial não consegue distinguir um banco de dados Demo de um ambiente de produção. Para isso, os dados devem:

1. **Ter consistência referencial** (usuário X sempre tem achados Y)
2. **Parecer reais** (ARNs válidos, IPs coerentes, timestamps sequenciais)
3. **Contar uma história** (padrões de ataque, comportamentos de risco)

## Arquitetura do Altar Tripartite

| Altar | Ferramenta | Base/Schema | Estratégia |
|-------|------------|-------------|------------|
| **MongoDB 4.4** | Faker + pymongo | `guardian_demo` | Documentos de scans, findings, resources |
| **Postgres** | Faker + psycopg2 | `demo_vault` | Logs de auditoria, histórico de compliance |
| **Redis** | redis-py | Keys prefixadas `demo:` | Sessões, rate-limits, cache |

## Estrutura de Arquivos

```
tests/mocks/seeders/
├── seed_mongodb.py      # Semeia MongoDB com Faker
├── seed_postgres.py     # Semeia Postgres com Faker
├── seed_redis.py        # Popula Redis com estado
├── seed_all.py          # Orquestra todos os seeders
├── config.py            # Configurações de conexão
└── generators/
    ├── aws_resources.py # Gera ARNs, IPs, instâncias
    ├── findings.py      # Gera achados de segurança
    └── users.py         # Gera usuários e perfis
```

## Namespace Isolation

```python
# Middleware intercepta demonstração
if user.tier == "DEMO":
    db = client["guardian_demo"]  # Isolado
else:
    db = client["guardian_prod"]  # Real
```

## Execução

```bash
# Semear ambiente Demo completo
cd tests/mocks/seeders
python seed_all.py --target 192.168.1.48

# Apenas MongoDB
python seed_mongodb.py --users 100 --findings 500

# Limpar Demo
python seed_all.py --clean
```

## Integração com LocalStack

O seeder pode também popular o LocalStack com:
- 50 instâncias EC2 "vulneráveis"
- 10 buckets S3 "abertos"
- 5 IAM users "over-privileged"

Veja: `LOCALSTACK_GUIDE.md`
