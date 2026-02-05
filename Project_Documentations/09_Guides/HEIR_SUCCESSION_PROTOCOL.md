# Protocolo de Sucessão do Herdeiro

> **Sprint 53** | Guardian Agent Enterprise v2.6 | Issue #441

## 📋 Visão Geral

O **Protocolo de Sucessão** garante a continuidade operacional do Guardian Agent por 40+ anos, mesmo após a ausência do operador original. O protocolo inclui:

1. **Cunhagem de Identidade** - Criação de chaves SSH e certificados
2. **Handshake de Verificação** - Teste de afinidade e confiança
3. **Manual do Operador** - Guia de emergência

---

## 🔑 Mint Heir Identity

Script: `jenkins/succession/mint_heir_identity.sh`

### Artefatos Gerados

| Arquivo | Descrição |
|---------|-----------|
| `heir_key` | Chave privada Ed25519 |
| `heir_key.pub` | Chave pública |
| `heir_certificate.pem` | Certificado X.509 (10 anos) |
| `emergency_token.b64` | Token de emergência (one-time) |
| `succession_ledger.json` | Registro de eventos |

### Uso

```bash
./jenkins/succession/mint_heir_identity.sh <HEIR_NAME>

# Exemplo:
./mint_heir_identity.sh "Carlos Successor"
```

---

## 🤝 Heir Handshake

Script: `jenkins/succession/heir_handshake.py`

### Etapas

1. **Verificação de Identidade** - Valida certificado e assinatura
2. **Teste de Afinidade** - Perguntas sobre o sistema
3. **Cálculo de Trust Score** - Pontuação de confiança
4. **Registro no Ledger** - Auditoria imutável

### Uso

```bash
python jenkins/succession/heir_handshake.py \
  --heir-cert /path/to/heir_certificate.pem \
  --heir-key /path/to/heir_key
```

---

## 📖 Manual do Operador Soberano

Documento: `jenkins/succession/MANUAL_OPERADOR_SOBERANO.md`

### Conteúdo

- **Procedimentos de Emergência**
- **Comandos Diários**
- **Localizações Críticas** (chaves, logs, configs)
- **Contatos de Escalação**
- **Certificado de Soberania**

---

## 🔗 Referências

- [mint_heir_identity.sh](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/succession/mint_heir_identity.sh)
- [heir_handshake.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/succession/heir_handshake.py)
- [MANUAL_OPERADOR_SOBERANO.md](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/succession/MANUAL_OPERADOR_SOBERANO.md)
