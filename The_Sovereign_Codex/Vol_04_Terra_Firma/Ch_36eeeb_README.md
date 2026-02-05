---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_36eeeb_README"
original_path: "examples/demo/isis_interactive/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📙 O Território Físico | Source: `examples/demo/isis_interactive/README.md`*

---

# ISIS Mirror World - Interactive Demo

> **"O Reflexo que Ensina"** - Demonstração interativa do ambiente de simulação AWS

## 🌙 O Que é o ISIS Mirror World?

O ISIS (Immersive Security Intelligence Simulation) é um mundo espelhado que simula uma infraestrutura AWS completa para fins de:

- **Demonstração** sem necessidade de credenciais AWS reais
- **Treinamento** de operadores de segurança
- **Testes** de remediação sem risco
- **Validação** de decretos em ambiente seguro

## 📊 Recursos Simulados

| Serviço | Quantidade | Exemplos |
|---------|------------|----------|
| S3 | 47 buckets | public-data-leak, encrypted-vault |
| KMS | 12 keys | customer-master-key, rotation-disabled |
| EC2 | 156 instances | crypto-miner-infected, compliant-web |
| IAM | 34 users | admin-overprivileged, service-account |
| RDS | 8 instances | unencrypted-prod, public-snapshot |
| Security Groups | 23 grupos | open-to-world, ssh-restricted |

**Total: 16,385+ recursos simulados**

## 🚀 Executar o Demo

### Opção 1: CLI Interativo

```bash
# Modo demo com ISIS Mirror World
guardian go --demo

# Comandos disponíveis:
# > scan           - Escanear infraestrutura ISIS
# > decrees        - Ver decretos ativos
# > status         - Status do mundo ISIS
# > remediate      - Aplicar remediação (dry-run)
```

### Opção 2: Script Python

```bash
cd examples/demo/isis_interactive
pip install -r requirements.txt
python main.py
```

### Opção 3: Web Demo (Swagger UI)

```bash
# Iniciar servidor
cd docs/api
python -m http.server 8080

# Acessar: http://localhost:8080
```

## 🎮 Cenários de Demonstração

### Cenário 1: Detecção de Bucket Público

```python
# O ISIS contém um bucket simulado com acesso público
bucket = "public-data-leak-bucket"
# Scanner detecta: PUBLIC_ACCESS, NO_ENCRYPTION, NO_VERSIONING
# Decreto aplicado: S3-SECURITY-001 (AUTO_REMEDIATE)
```

### Cenário 2: Crypto Miner Detection

```python
# EC2 instance simulada com comportamento anômalo
instance = "i-0abc123cryptominer"
# Scanner detecta: HIGH_CPU, UNKNOWN_PROCESS, SUSPICIOUS_NETWORK
# Decreto aplicado: EC2-THREAT-001 (TERMINATE)
```

### Cenário 3: Key Rotation Compliance

```python
# KMS key sem rotação automática
key = "alias/customer-data-key"
# Scanner detecta: ROTATION_DISABLED
# Decreto aplicado: KMS-ROTATION-001 (AUTO_REMEDIATE)
```

## 🏗️ Arquitetura

```
┌─────────────────────────────────────────────────────────────┐
│                     REAL WORLD (Horus)                      │
│  AWS API → boto3 → Scanner → Findings → Remediation        │
└─────────────────────────────────────────────────────────────┘
                              │
                              │ GUARDIAN_DEMO_MODE=true
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                   ISIS MIRROR WORLD                          │
│  ┌─────────────┐    ┌──────────────┐    ┌───────────────┐  │
│  │ IsisSession │───▶│  IsisClient  │───▶│   MongoDB     │  │
│  │ (mock boto3)│    │ (intercepts) │    │ (16k+ docs)   │  │
│  └─────────────┘    └──────────────┘    └───────────────┘  │
│                                                              │
│  Serviços Simulados: S3, KMS, EC2, IAM, RDS, VPC, Lambda   │
└─────────────────────────────────────────────────────────────┘
```

## 📝 Código do Demo

Veja `main.py` para o script interativo completo que demonstra:

1. Conexão com ISIS Mirror World
2. Scan de recursos simulados
3. Detecção de findings
4. Avaliação de decretos
5. Aplicação de remediação (dry-run)

## 🔐 Segurança

O ISIS Mirror World:

- ✅ Não requer credenciais AWS reais
- ✅ Não faz chamadas para AWS
- ✅ Dados são 100% simulados
- ✅ Remediações são no-op (dry-run)
- ✅ Perfeito para demos e treinamentos
