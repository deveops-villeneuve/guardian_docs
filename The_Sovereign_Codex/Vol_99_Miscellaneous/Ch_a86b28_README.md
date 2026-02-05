---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_a86b28_README"
original_path: "examples/python/01_basic_scan/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `examples/python/01_basic_scan/README.md`*

---

# Basic Scan Example

Este exemplo demonstra como executar um scan básico de segurança em uma conta AWS usando o Guardian Agent.

## Pré-requisitos

```bash
pip install httpx python-dotenv
```

## Configuração

Crie um arquivo `.env`:

```env
GUARDIAN_API_URL=http://localhost:8000/v1
GUARDIAN_API_KEY=your-api-key
AWS_ACCOUNT_ID=123456789012
```

## Execução

```bash
python main.py
```

## O que este exemplo faz

1. Conecta à API do Guardian Agent
2. Inicia um scan nos serviços S3, EC2 e IAM
3. Aguarda a conclusão do scan
4. Exibe os resultados com contagem de findings
