---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_137ef8_19_END_TO_END_TESTING_PROTOCOL"
original_path: "Project_Documentations/19_END_TO_END_TESTING_PROTOCOL.md"
migration_date: "2026-01-31"
---

# 19 End To End Testing Protocol

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/19_END_TO_END_TESTING_PROTOCOL.md`*

---

# Protocolo de Testes Fim-a-Fim: O Ritual Soberano

**Versão**: 1.0
**Data**: 2026-01-16
**Autor**: Guardian Architect (AI)

---

## 1. Visão Geral

Este documento define o "Ritual Soberano", a sequência sagrada de validação para garantir que o **Guardian Agent Enterprise (v4.2)** esteja operando em perfeita harmonia. Ele cobre desde o despertar do sistema (Startup) até a validação profunda de cada um dos 5 Contextos (Pilares).

## 2. O Despertar (Startup Sequence)

Antes de invocar qualquer contexto, o ambiente deve ser preparado.

### 2.1. Infraestrutura Basal

1. **Banco de Dados (Isis Heart)**
    * **Comando**: `podman start guardian-mongo`
    * **Validação**: `./scripts/contexts/isis_temple.sh status`
    * **Sucesso**: `🟢 Isis is ALIVE`

2. **Mock Servers (Mirror World)**
    * **Comando**: `./scripts/contexts/osiris_judge.sh mock &`
    * **Validação**: `curl http://localhost:8888/health`
    * **Sucesso**: `{"status": "ok", "mode": "mock"}`

3. **Compilação do CLI**
    * **Comando**: `go build -o dist/guardian-cli ./cmd/guardian-cli`
    * **Validação**: `./dist/guardian-cli --version`
    * **Sucesso**: `Guardian CLI v4.1 - Sovereign Edition`

---

## 3. Os 5 Pilares (Validação de Contexto)

Execute estes testes sequencialmente para validar cada domínio.

### 3.1. Horus (AWS Visibility)

**O que testa**: Scanner AWS (S3, EC2, IAM) e Relatórios.

* **Comando**: `./scripts/contexts/horus_eye.sh scan s3 123456789012`
* **Cenário Real**: Requer credenciais AWS exportadas.
* **Cenário Sandbox**: Se sem credenciais, deve falhar ou entrar em modo de demonstração (se implementado).
* **Critério de Sucesso**: Saída JSON contendo recursos S3 ou mensagem de erro clara de "No Credentials".

### 3.2. Isis (Persistence & Remediation)

**O que testa**: Conexão MongoDB, Persistência de Estado e Limpeza.

* **Teste de Estado**:
  * **Comando**: `./scripts/contexts/isis_temple.sh status`
  * **Sucesso**: Status "RUNNING" e contagem de documentos > 0.
* **Teste de Limpeza (CUIDADO)**:
  * **Comando**: `./scripts/contexts/isis_temple.sh clean`
  * **Entrada**: `y`
  * **Sucesso**: `✨ Tabula Rasa restored.`

### 3.3. Osiris (Audit & Valuation)

**O que testa**: Cálculo de Trust Score e Logs de Auditoria.

* **Teste de Auditoria**:
  * **Comando**: `./scripts/contexts/osiris_judge.sh audit`
  * **Sucesso**: Exibe as últimas linhas do log `~/.guardian/guardian.log`.
* **Teste de Confiança**:
  * **Comando**: `./scripts/contexts/osiris_judge.sh weigh`
  * **Sucesso**: Exibe o Trust Score atual da sessão (ex: 1.0 ou 0.9).

### 3.4. Thoth (GCP Sovereignty)

**O que testa**: Simulação do Mirror World para Google Cloud.

* **Comando**: `./scripts/contexts/thoth_library.sh simulate`
* **Critério de Sucesso**:
  * Mensagem: `🔮 Entering Thoth Mirror World`
  * Output: Lista simulada de Buckets GCP e instâncias Compute Engine.

### 3.5. Amon (Azure Sovereignty)

**O que testa**: Simulação Sovereign e detecção de falta de credenciais.

* **Comando**: `./scripts/contexts/amon_hidden.sh simulate`
* **Critério de Sucesso**:
  * Mensagem: `🤫 Entering Amon Hidden World`
  * Fallback: `⚠️ Falling back to Simulation Mode (Mock)`
  * Output: JSON simulado de recursos Azure.

---

## 4. O Ciclo Soberano (Teste Fim-a-Fim)

Este cenário simula o fluxo completo de defesa.

**Cenário**: "A Invasão Simulada" (The Intruder)

1. **Detecção (Horus/Thoth)**:
    * Execute: `./scripts/contexts/thoth_library.sh simulate`
    * Resultado: Detecta `bucket-publico-gcp`.

2. **Valoração (Osiris)**:
    * Verifique logs: `./scripts/contexts/osiris_judge.sh audit`
    * Busque por: `[RISK_ASSESSMENT] High Risk detected`.

3. **Remediação (Isis)**:
    * Simule a correção (via comando direto CLI se script não cobrir):
    * `./dist/guardian-cli remediate --resource bucket-publico-gcp --action encrypt`
    * Sucesso: `✅ Remediation Applied`.

4. **Verificação (Osiris)**:
    * Cheque Trust Score: `./scripts/contexts/osiris_judge.sh weigh`
    * Esperado: Trust Score restaurado ou mantido.

---

## 5. Recuperação de Falhas (Disaster Recovery)

Se o ritual falhar:

* **BD Morto**: `podman restart guardian-mongo`
* **Sessão Expirada**: `rm ~/.guardian/session.lock` (Forçar re-login)
* **CLI Quebrado**: `go clean -cache && go build ...`
* **Credenciais Vazadas**: `unset AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY` e reinicie o shell.

---

## 6. O Ritual do Caos (Chaos Engineering)

Para garantir a resiliência do sistema, invocamos o **Crazy Monkey** (The Trickster) para injetar falhas controladas.

### 6.1. Latência do Vazio (Latency Injection)

**Cenário**: Simular lentidão na rede AWS.

1. **Configurar**: Crie/Atualize `chaos_config.json`:

    ```json
    {
      "rules": [
        {
          "id": "slow-s3",
          "description": "Slow down S3 calls",
          "condition": { "region": "us-east-1", "action": "s3:ListBuckets", "probability": 1.0 },
          "effect": { "type": "latency", "params": { "duration_ms": 2000 } }
        }
      ]
    }
    ```

2. **Executar**: `./scripts/contexts/set_chaos.sh apply chaos_config.json`
3. **Verificar**: Execute `./scripts/contexts/horus_eye.sh scan s3 ...`. Deve demorar ~2s a mais.

### 6.2. O Toque de Set (Error Injection)

**Cenário**: Simular falha catastrófica (500) na API de Autenticação.

1. **Configurar**:

    ```json
    {
      "rules": [
        {
          "id": "auth-fail",
          "description": "Break Login",
          "condition": { "action": "auth:Login", "probability": 1.0 },
          "effect": { "type": "error", "params": { "code": "AUTH_DOWN", "status_code": 503, "message": "Service unavailable" } }
        }
      ]
    }
    ```

2. **Verificar**: Tente login. Deve falhar com 503.

---

## Fim do Protocolo
