---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_1e8efa_README"
original_path: "examples/python/02_decree_enforcement/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📁 Miscellaneous | Source: `examples/python/02_decree_enforcement/README.md`*

---

# Decree Enforcement Example

Este exemplo demonstra como buscar, avaliar e aplicar decretos de segurança.

## Pré-requisitos

```bash
pip install httpx python-dotenv
```

## Configuração

Crie um arquivo `.env`:

```env
GUARDIAN_API_URL=http://localhost:8000/v1
GUARDIAN_API_KEY=your-api-key
```

## Execução

```bash
python main.py
```

## O que este exemplo faz

1. Busca decretos por serviço (S3)
2. Busca decretos por nível de risco (CRITICAL)
3. Avalia um recurso contra os decretos
4. Executa um decreto em modo dry-run
