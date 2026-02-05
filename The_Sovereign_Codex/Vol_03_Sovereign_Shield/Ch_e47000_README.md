---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_e47000_README"
original_path: "Project_Documentations/03_Testing/04_security/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/03_Testing/04_security/README.md`*

---

# Guardian Agent Security Tests

Testes de segurança organizados por nível de profundidade.

## Níveis de Segurança

| Nível | Categoria | Descrição | Frequência | Bloqueante |
|:-----:|-----------|-----------|------------|:----------:|
| **L1** | SAST | Análise estática de código | Cada commit | ✅ |
| **L2** | Secrets | Detecção de credenciais | Cada commit | ✅ |
| **L3** | Dependencies | Vulnerabilidades em deps | Diário | ⚠️ |
| **L4** | DAST | Análise dinâmica (runtime) | Semanal | ⚠️ |
| **L5** | Penetration | Testes de penetração | Release | ❌ |
| **L6** | Compliance | Verificação de compliance | Release | ❌ |

## Estrutura

```
tests/security/
├── sast/           # L1: Static Analysis Security Testing
├── secrets/        # L2: Secrets Detection
├── dependencies/   # L3: Dependency Vulnerability Scanning
├── dast/           # L4: Dynamic Application Security Testing
├── penetration/    # L5: Penetration Testing
└── compliance/     # L6: Compliance Verification
```

## Executando Testes

### Por Nível

```bash
# L1: SAST (rápido, cada commit)
pytest tests/security/sast/ -v

# L2: Secrets (rápido, cada commit)
pytest tests/security/secrets/ -v

# L3: Dependencies (médio, diariamente)
pytest tests/security/dependencies/ -v

# L4: DAST (lento, semanalmente)
pytest tests/security/dast/ -v

# L5: Penetration (muito lento, releases)
pytest tests/security/penetration/ -v

# L6: Compliance (lento, releases)
pytest tests/security/compliance/ -v
```

### Pipeline Stages

```bash
# Pre-commit (L1 + L2)
pytest tests/security/sast/ tests/security/secrets/ -v

# Daily (L3)
pytest tests/security/dependencies/ -v

# Weekly (L4)
pytest tests/security/dast/ -v

# Release (L5 + L6)
pytest tests/security/penetration/ tests/security/compliance/ -v
```

## OWASP Top 10 Coverage

| # | Vulnerabilidade | Nível | Status |
|:-:|-----------------|:-----:|:------:|
| A01 | Broken Access Control | L4 | ✅ |
| A02 | Cryptographic Failures | L1 | ✅ |
| A03 | Injection | L1, L4 | ✅ |
| A04 | Insecure Design | L1 | ⚠️ |
| A05 | Security Misconfiguration | L2, L4 | ✅ |
| A06 | Vulnerable Components | L3 | ✅ |
| A07 | Auth Failures | L4 | ✅ |
| A08 | Software/Data Integrity | L1 | ✅ |
| A09 | Logging Failures | L1 | ⚠️ |
| A10 | SSRF | L1, L4 | ✅ |

## Ferramentas Integradas

| Ferramenta | Categoria | Uso |
|------------|-----------|-----|
| Bandit | SAST | `bandit -r src/` |
| Semgrep | SAST | `semgrep --config auto` |
| detect-secrets | Secrets | `detect-secrets scan` |
| Safety | Dependencies | `safety check` |
| pip-audit | Dependencies | `pip-audit` |
| govulncheck | Dependencies | `govulncheck ./...` |

## CI/CD Integration

```yaml
security-tests:
  stage: security
  script:
    # L1 + L2 (blocking)
    - pytest tests/security/sast/ tests/security/secrets/ -v

    # L3 (warning only)
    - pytest tests/security/dependencies/ -v || true
  allow_failure: false
```
