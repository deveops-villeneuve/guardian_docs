---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_4f311a_memory_deploy_podman"
original_path: "Project_Documentations/05_infrastructure/memory_deploy_podman.md"
migration_date: "2026-01-31"
---

# Memory Deploy Podman

> *From 📙 O Território Físico | Source: `Project_Documentations/05_infrastructure/memory_deploy_podman.md`*

---

# Memory & Blueprint: Deploy Sovereign com Podman

Este documento captura os problemas críticos enfrentados, as soluções implementadas e o blueprint definitivo para a implantação da stack Sovereign (Guardian Agent) em um nó remoto usando Podman.

## 1. Problemas e Soluções (Troubleshooting Memory)

### A. Falha de Conexão MongoDB (Connection Refused)

* **Sintoma**: `pymongo.errors.ServerSelectionTimeoutError: Connection refused` nos logs dos Scanners. `nc -zv <host> 27017` falhava externamente.
* **Causa Raiz**: O container MongoDB oficial liga-se a `127.0.0.1` por padrão. Além disso, o manifesto YAML usava `command:` que sobrescrevia o `docker-entrypoint.sh` original, impedindo a inicialização correta se os argumentos não fossem passados adequadamente.
* **Solução**:
    1. **YAML**: Alterado de `command` para `args: ["mongod", "--bind_ip_all"]`. Isso garante que o entrypoint original seja executado E que o Mongo escute em `0.0.0.0`.
    2. **Código**: Removido URI hardcoded (`localhost`) no `main.py` e substituído por `settings.mongo_uri` injetado via variável de ambiente.

### B. Falha de Credenciais AWS (NoCredentialsError)

* **Sintoma**: Scanners iniciavam mas falhavam ao tentar acessar APIs da AWS (Botocore NoCredentialsError) com erro `Unable to locate credentials`.
* **Causa Raiz**: As variáveis de ambiente `AWS_ACCESS_KEY_ID` e `AWS_SECRET_ACCESS_KEY` não estavam sendo injetadas nos containers dos scanners no manifesto YAML.
* **Solução**:
    1. **Segurança**: Criado arquivo `.aws_secrets` (não versionado) em `infrastructure/podman/` para armazenar as credenciais.
    2. **Script de Deploy**: Atualizado `deploy_addons_v2.sh` para carregar este arquivo e injetar as variáveis no manifesto do Podman (`- name: AWS_ACCESS_KEY_ID`, `value: "$AWS_ACCESS_KEY_ID"`).

### C. "God Image" vs Múltiplos Dockerfiles

* **Problema**: Complexidade em manter múltiplos Dockerfiles sincronizados e garantir que todas as dependências (Python, System libs) estivessem presentes em todos os serviços.
* **Solução**: Adoção da estratégia **"God Image"** (`guardian-api:v4.0`). Uma imagem única contendo todo o código fonte e dependências. A diferenciação de serviço é feita apenas pelo `command` no momento do deploy.

### D. Exaustão de Disco no Host Remoto

* **Sintoma**: Falha no `podman load` ou `build` com "No space left on device".
* **Solução**: Implementação de limpeza preventiva. O script de deploy agora executa (ou deve-se executar manualmente) `podman system prune -a -f` periodicamente. Além disso, foi realizada a migração do armazenamento do Podman para um disco maior (`/media/villeneuve/Villeneuve`).

---

## 2. Blueprint de Implantação (Ponta a Ponta)

### Pré-requisitos

* Acesso SSH ao nó remoto (`192.168.1.83`).
* Serviço `podman.socket` ativo ou registro local (`localhost:5000`) acessível.
* Arquivo `infrastructure/podman/.aws_secrets` configurado com as credenciais da AWS.

### Fluxo do Processo (`deploy_addons_v2.sh`)

1. **Setup de Ambiente**:
    * Leitura das variáveis locais (`MONGO_URI`, `REDIS_URL`) e segredos (`.aws_secrets`).
    * Criação de diretórios remotos via SSH.

2. **Geração de Manifestos**:
    * O script gera arquivos YAML (`03-ai-stack-v2.yaml`, `04-scanners-v2.yaml`, etc.) dinamicamente em `/tmp`.
    * **Injeção de Segredos**: As variáveis de ambiente carregadas são substituídas nos valores dos manifestos neste momento.

3. **Upload e Deploy**:
    * `scp` dos arquivos YAML para o host remoto.
    * `podman play kube --replace <arquivo.yaml>`: Derruba os pods antigos e sobe os novos usando a imagem "God Image" presente no registro local do nó remoto.

4. **Verificação**:
    * **Automatizada**: Executar `./infrastructure/podman/monitor_logs.sh` para abrir terminais monitorando os principais serviços.
    * **Manual**:
        * Checagem de logs: `podman logs guardian-scanners-scanner-infrastructure`.
        * Checagem de portas: `0.0.0.0:27017` (Mongo), `0.0.0.0:5555` (Flower), `0.0.0.0:8000` (API).

### Comandos Chave

```bash
# 1. Configurar Credenciais (apenas na 1ª vez ou rotação)
# Crie o arquivo infrastructure/podman/.aws_secrets com:
export AWS_ACCESS_KEY_ID=...
export AWS_SECRET_ACCESS_KEY=...

# 2. Executar Deploy
./infrastructure/podman/deploy_addons_v2.sh

# 3. Monitorar Logs (Abre 4 terminais)
./infrastructure/podman/monitor_logs.sh
```
