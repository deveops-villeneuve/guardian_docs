---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_458264_JENKINS_SETUP"
original_path: "Project_Documentations/03_Testing/E2E/JENKINS_SETUP.md"
migration_date: "2026-01-31"
---

# Jenkins Setup

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/E2E/JENKINS_SETUP.md`*

---

# Configuração do Pipeline E2E no Jenkins Local

Como a automação não pôde autenticar no Jenkins (Porta 8080), siga estes passos para criar o Job manualmente.

## 1. Acessar Jenkins
Abra [http://localhost:8080](http://localhost:8080) e faça login.

## 2. Criar Novo Item
1. Clique em **New Item** (Novo Item).
2. Nome: `EGA_E2E_Tests`
3. Tipo: **Pipeline**
4. Clique em **OK**.

## 3. Configurar Pipeline
Na seção **Pipeline** (final da página):
1. **Definition**: `Pipeline script from SCM`
2. **SCM**: `Git`
3. **Repository URL**: `/home/villeneuve/Github/guardian_agent_enterprise`
   * *(Nota: Como o Jenkins está rodando localmente via Podman, certifique-se que ele tem acesso a este volume ou use o path montado no container)*
4. **Script Path**: `jenkins/Jenkinsfile.e2e`

## 4. Executar
1. Clique em **Save**.
2. Clique em **Build with Parameters**.
3. Insira suas credenciais AWS (ou deixe `testing` para validar a infraestrutura sem custos).
