---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_c7783a_WORKFLOW_CI_CD"
original_path: "Project_Documentations/04_Architecture/03_technology/WORKFLOW_CI_CD.md"
migration_date: "2026-01-31"
---

# Workflow Ci Cd

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/WORKFLOW_CI_CD.md`*

---

# Workflow do Projeto, CI/CD e QA

Este documento detalha o fluxo de trabalho de desenvolvimento, os processos de Garantia de Qualidade (QA), Integração Contínua (CI) e Entrega Contínua (CD) do **Guardian Agent Enterprise**, com foco na arquitetura do **Jenkins Local Pipeline**.

## 1. Workflow de Desenvolvimento

O ciclo de vida do desenvolvimento segue um fluxo rigoroso para garantir a estabilidade e qualidade do código.

### 1.1. Fluxo de Git (Feature Branch Workflow)
1.  **Main Branch (`main`)**: Fonte da verdade. O código aqui é sempre estável e pronto para deploy (embora o deploy seja simulado localmente no momento).
2.  **Feature Branches (`feature/nome-da-feature`)**: Todo desenvolvimento ocorre em branches isoladas criadas a partir da `main`.
3.  **Pull Requests (PR)**:
    *   Nenhum código é commitado diretamente na `main`.
    *   PRs exigem revisão e passagem em todos os testes automatizados.
    *   **Resolução de Conflitos**: Deve ser feita na feature branch (via `git merge main` ou `rebase`) antes do merge.

### 1.2. Padrões de Commit
*   Uso de mensagens semânticas (Conventional Commits): `feat:`, `fix:`, `docs:`, `chore:`, `refactor:`.
*   Exemplo: `feat(ai-agent): implement hybrid compliance calculation`

---

## 2. Quality Assurance (QA)

A estratégia de QA é baseada em uma pirâmide de testes sólida e metodologias BDD/ATDD.

### 2.1. Níveis de Teste
1.  **Testes Unitários (Base da Pirâmide)**:
    *   **Localização**: Co-localizados em `src/.../unit_tests/` (ex: `src/guardian_agent/ai_agent/models/unit_tests/`).
    *   **Foco**: Testar lógica isolada de funções e classes.
    *   **Mocking**: Dependências externas (AWS, DB) são **sempre** mockadas.
    *   **Cobertura**: Meta de >80% para módulos críticos.

2.  **Testes de Integração**:
    *   **Localização**: `tests/integration/`.
    *   **Foco**: Verificar a comunicação entre módulos (ex: Scanner -> Banco de Dados, API -> Scanner).
    *   **Mocking**: Parcial (pode usar banco em memória ou mocks de alto nível).

3.  **Testes End-to-End (E2E) (Topo)**:
    *   **Localização**: `tests/e2e/`.
    *   **Foco**: Validação de fluxos completos do usuário/sistema. Simula o ambiente real tanto quanto possível (com credenciais AWS de teste ou LocalStack).

### 2.2. Metodologia ATDD (Acceptance Test-Driven Development)
Todo desenvolvimento de teste deve seguir o padrão ATDD:
1.  **Especificação (`ATDD.md`)**: Cada diretório de teste deve ter um arquivo `ATDD.md` descrevendo cenários no formato **Given-When-Then**.
    *   *Exemplo*: `Given: An AWS scanner; When: scan() is called; Then: It should return a list of resources.`
2.  **Identificação Única**: Cada cenário recebe um ID (ex: `PRED-001`, `INT-005`).
3.  **Vínculo no Código**: Testes são decorados com `@pytest.mark.atdd("ID")` para rastreabilidade.

### 2.3. Regras do Cursor AI (`.cursorrules`)
*   O agente de IA segue regras estritas de QA antes de submeter código:
    *   **Análise Prévia**: Ler código antes de escrever.
    *   **Validação**: Rodar testes relevantes.
    *   **Confirmação**: Terminar respostas com "⭐⭐⭐⭐⭐" para indicar conformidade.

---

## 3. Continuous Integration (CI) - Jenkins Local Pipeline

O projeto utiliza uma infraestrutura de CI local baseada em Jenkins rodando em Podman, orquestrada via scripts Python.

### 3.1. Arquitetura do Pipeline (`Jenkinsfile`)
O pipeline é modular e definido como código (Pipeline as Code).

*   **Agente**: Executa localmente (`agent any`).
*   **Workflow do Job**:
    1.  **Initialize**: Determina qual módulo testar com base no nome do Job.
    2.  **Preparação**: Configura o ambiente (Diretórios, Venv).
    3.  **Setup**: Sincroniza código (via `rsync` ou `git checkout`) para o workspace do Jenkins.
    4.  **PythonRun**: Valida o ambiente Python (v3.11).
    5.  **Test Execution**: Executa `pytest` com geração de relatórios JUnit XML e Coverage HTML/XML.
    6.  **Post Actions**: Publica artefatos e relatórios no dashboard do Jenkins.

### 3.2. Modularidade dos Jobs
O script `jenkins/create_modular_jobs.py` gera automaticamente 6 jobs especializados para permitir paralelismo e feedback rápido:

| Job Name | Alvo (`TARGET_PATH`) | Pacote de Cobertura | Descrição |
| :--- | :--- | :--- | :--- |
| **Guardian_API_Tests** | `tests/unit/src/api` | `src/api` | Testes da FastAPI |
| **Guardian_Scanner_Tests** | `tests/unit/src/.../scanner` | `src/.../scanner` | Testes de Scanners AWS |
| **Guardian_AI_Agent_Tests** | `tests/unit/src/.../ai_agent` | `src/.../ai_agent` | Testes de IA e ML |
| **Guardian_Analyzer_Tests** | `tests/unit/src/.../analyzer` | `src/.../analyzer` | Testes de Compliance |
| **Guardian_Core_Tests** | `tests/unit/src/guardian_agent` | `src/guardian_agent` | Core (Orchestrator, DB) |
| **Guardian_MCP_Tests** | `tests/unit/src/mcp` | `src/mcp` | Protocolo de Contexto de Modelo |

### 3.3. Modos de Execução
Os jobs suportam 3 modos, controlados via parâmetros:
1.  **TOGETHER** (Padrão): Roda todos os testes do módulo em paralelo (rápido).
2.  **ONE_BY_ONE**: Roda arquivo por arquivo isoladamente (útil para debugar vazamento de estado/memória).
3.  **SINGLE_FILE**: Executa apenas um arquivo específico selecionado no dropdown (foco total na correção de bugs).

---

## 4. Continuous Delivery (CD)

Atualmente, o CD é simulado localmente, mas a arquitetura está pronta para expansão.

### 4.1. Processo de Release (Teórico/Futuro)
1.  **Build**: Empacotamento da aplicação PEX ou Container Docker.
2.  **Staging**: Deploy automático para ambiente de homologação após merge na `main`.
3.  **Production**: Deploy manual ou aprovado para produção.

### 4.2. Containerização
*   O projeto é container-ready, rodando sobre **Podman**.
*   Infraestrutura de CI (Jenkins) já é totalmente containerizada.

---

## 5. Resumo da Infraestrutura de Testes

| Componente | Ferramenta | Configuração |
| :--- | :--- | :--- |
| **Runner** | Jenkins (Podman) | `http://192.168.1.48:8090` |
| **Linguagem** | Python 3.11 | `venv_jenkins` |
| **Framework** | Pytest | `pytest.ini` |
| **Coverage** | Pytest-Cov | Relatórios HTML/XML |
| **Trigger** | CLI / Webhook | `jenkins/trigger_test.py` |
| **SafeGuards** | AVX Probe | `conftest.py` (Detecta CPU legada) |
