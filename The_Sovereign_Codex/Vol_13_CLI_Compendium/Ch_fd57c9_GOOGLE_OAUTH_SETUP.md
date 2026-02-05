---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_fd57c9_GOOGLE_OAUTH_SETUP"
original_path: "Project_Documentations/18_Guardian_CLI/GOOGLE_OAUTH_SETUP.md"
migration_date: "2026-01-31"
---

# Google Oauth Setup

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/GOOGLE_OAUTH_SETUP.md`*

---

# Configuração do Google OAuth 2.0

Para obter o `GOOGLE_CLIENT_ID` e `GOOGLE_CLIENT_SECRET`, siga os passos abaixo:

## 1. Acesse o Google Cloud Console

- Vá para: [console.cloud.google.com](https://console.cloud.google.com/)
- Faça login com sua conta `lineuve@gmail.com`.

## 2. Crie um Novo Projeto

- Clique no seletor de projetos (topo da página, ao lado do logo Google Cloud).
- Clique em **"Novo Projeto"**.
- Nomeie como `Guardian-Terminal` e clique em **Criar**.

## 3. Configure a Tela de Consentimento (OAuth Consent Screen)

- No menu lateral esquerdo, vá em **APIs e Serviços** > **Tela de permissão OAuth**.
- Escolha **Externo** (ou *Interno* se você tiver uma organização G-Suite/Workspace).
- Clique em **Criar**.
- **Informações do App:**
  - Nome: `Guardian Terminal`
  - E-mail de suporte: `lineuve@gmail.com`
- **Dados de Contato:** Insira seu e-mail novamente.
- Clique em **Salvar e Continuar** até o final (não precisa adicionar Escopos extras por enquanto).
- **Usuários de Teste** (Importante se escolheu "Externo"):
  - Clique em **Add Users**.
  - Adicione: `lineuve@gmail.com`.
  - Isso permite que você faça login enquanto o app não é verificado pelo Google.

## 4. Crie as Credenciais

- No menu lateral, vá em **Credenciais**.
- Clique em **+ CRIAR CREDENCIAIS** > **ID do cliente OAuth**.
- **Tipo de Aplicativo:** Escolha **Aplicativo da Web**.
- **Nome:** `Guardian Localhost`.
- **Origens JavaScript autorizadas:**
  - Adicione: `http://localhost:8000`
  - Adicione: `http://127.0.0.1:8000`
- **Leste URIs de redirecionamento autorizados (MUITO IMPORTANTE):**
  - Adicione: `http://localhost:8000/auth/google`
  - Adicione: `http://127.0.0.1:8000/auth/google`
- Clique em **Criar**.

## 5. Copie e Configure

Uma janela se abrirá com "Cliente OAuth criado".

- Copie o **ID do cliente** (`GOOGLE_CLIENT_ID`).
- Copie a **Chave secreta do cliente** (`GOOGLE_CLIENT_SECRET`).

## 6. Ative no Terminal

Pare o servidor atual (`Ctrl+C`) e rode:

```bash
export GOOGLE_CLIENT_ID="seu-id-copiado-aqui"
export GOOGLE_CLIENT_SECRET="seu-segredo-copiado-aqui"
export GUARDIAN_AUTH_REQUIRED="true"  # Opcional: Para forçar login
export GUARDIAN_ALLOWED_EMAIL="lineuve@gmail.com"

# Reinicie o servidor
uvicorn src.web.backend.terminal_server:app --reload --host 127.0.0.1 --port 8000
```
