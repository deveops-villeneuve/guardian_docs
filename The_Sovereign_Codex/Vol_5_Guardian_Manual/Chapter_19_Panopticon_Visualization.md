---
codex: Guardian Agent Enterprise
volume: "Vol_5_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter: 19
chapter_title: "Panopticon Visualization"
original_source: "PANOPTICON.md"
migration_date: "2026-01-31"
semantic_tags:
  - guardian
  - sovereign
  - cloud-security
  - 5-guardian-manual
---

# Chapter 19: Panopticon Visualization

> *From 📓 O Manual do Guardião*

---

# Guardian Panopticon - Frontend Web

> **Versão**: 0.1.0 | **Data**: 2026-01-21 | **Status**: Desenvolvimento

---

## 🎯 Visão Geral

O **Panopticon** é a interface web do Guardian Agent Enterprise, construída com Next.js 16 e React 19. O nome vem da filosofia do "olho que tudo vê" - uma visão unificada de toda a infraestrutura cloud.

### Stack Tecnológica

| Tech         | Versão  | Propósito           |
| ------------ | ------- | ------------------- |
| Next.js      | 16.1.1  | Framework React SSR |
| React        | 19.2.3  | UI Components       |
| Tailwind     | 4.x     | Styling             |
| Three.js     | 0.160.0 | Visualização 3D     |
| Axios        | 1.13.2  | HTTP Client         |
| Lucide React | 0.562.0 | Ícones              |

---

## 📊 Arquitetura

```text
┌─────────────────────────────────────────────────────────┐
│                    PANOPTICON (Next.js)                 │
├─────────────────────────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐ │
│  │ Dashboard│  │ Findings │  │ Reports  │  │Remediate│ │
│  │   /      │  │/findings │  │ /reports │  │/remediat│ │
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘ │
├─────────────────────────────────────────────────────────┤
│                    COMPONENTS                           │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐ │
│  │Topology3D│  │ Neural   │  │Remedation│  │SymbioticL│ │
│  │(Three.js)│  │Evolution │  │  Queue   │  │  Login  │ │
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘ │
├─────────────────────────────────────────────────────────┤
│                     API LAYER                           │
│  ┌─────────────────────────────────────────────────────┐│
│  │  src/lib/api.ts → Guardian API (localhost:8000)    ││
│  └─────────────────────────────────────────────────────┘│
└─────────────────────────────────────────────────────────┘
                          │
                          ▼
              ┌─────────────────────┐
              │   Guardian API      │
              │   (FastAPI Python)  │
              └─────────────────────┘
                          │
                          ▼
              ┌─────────────────────┐
              │      MongoDB        │
              │   guardian_agent    │
              └─────────────────────┘
```

---

## 📁 Estrutura de Diretórios

```text
src/guardian-panopticon/
├── src/
│   ├── app/                    # Next.js App Router
│   │   ├── page.tsx            # Dashboard principal
│   │   ├── layout.tsx          # Layout global
│   │   ├── globals.css         # Estilos globais
│   │   ├── login/page.tsx      # Página de login
│   │   ├── findings/page.tsx   # Lista de findings
│   │   ├── remediation/page.tsx# Fila de remediação
│   │   └── reports/page.tsx    # Relatórios
│   │
│   ├── components/             # Componentes React
│   │   ├── Topology3D.tsx      # Visualização 3D da infra
│   │   ├── RemediationQueue.tsx# Fila de remediação
│   │   ├── auth/
│   │   │   └── SymbioticLogin.tsx
│   │   └── neural/
│   │       ├── NeuralEvolution.tsx
│   │       └── VaccinePromotionButton.tsx
│   │
│   ├── lib/                    # Utilitários
│   │   ├── api.ts              # Cliente HTTP
│   │   └── auth.ts             # Autenticação
│   │
│   ├── context/                # React Context
│   │
│   ├── utils/                  # Helpers
│   │   └── mockData.ts         # Dados mock para dev
│   │
│   └── middleware.ts           # Middleware Next.js
│
├── public/                     # Assets estáticos
├── package.json
├── next.config.ts
├── tailwind.config.ts
└── tsconfig.json
```

---

## 🔐 Autenticação

O Panopticon usa JWT para autenticação:

1. **Login**: `POST /v1/auth/login`
2. **Token**: Armazenado em cookie `guardian_token`
3. **Middleware**: Valida token em rotas protegidas

```typescript
// middleware.ts
export function middleware(request: NextRequest) {
  const token = request.cookies.get("guardian_token");
  if (!token && isProtectedRoute(request.pathname)) {
    return NextResponse.redirect("/login");
  }
}
```

---

## 🎨 Features Visuais

### Topology3D

Visualização 3D da infraestrutura cloud usando Three.js e react-force-graph-3d:

- Nós = Recursos AWS/GCP/Azure
- Arestas = Dependências
- Cores = Severidade de findings

### NeuralEvolution

Dashboard de evolução do sistema biomimético:

- Trust scores
- Drift indexes
- Vaccination status

### RemediationQueue

Fila de ações de remediação:

- Priorização por severidade
- Auto-remediation toggle
- Histórico de ações

---

## 🚀 Como Executar

```bash
# Desenvolvimento
cd src/guardian-panopticon
npm install
npm run dev     # http://localhost:3000

# Produção
npm run build
npm run start
```

### Variáveis de Ambiente

```env
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_GUARDIAN_TIER=demo
```

---

## 🔗 Integração com Guardian API

| Endpoint                      | Método | Descrição        |
| ----------------------------- | ------ | ---------------- |
| `/v1/findings`                | GET    | Lista findings   |
| `/v1/findings/{id}/remediate` | POST   | Remedia finding  |
| `/v1/reports`                 | GET    | Lista relatórios |
| `/v1/scans`                   | POST   | Inicia scan      |
| `/v1/auth/login`              | POST   | Login            |
| `/v1/auth/me`                 | GET    | Usuário atual    |

---

## 📊 Tiers e Features

| Feature           | Demo | Pro | Premium+ |
| ----------------- | :--: | :-: | :------: |
| Dashboard básico  |  ✅  | ✅  |    ✅    |
| Topology3D        |  ❌  | ✅  |    ✅    |
| Remediation Queue |  ❌  | ✅  |    ✅    |
| Reports Export    |  ❌  | ❌  |    ✅    |

---

## 🔗 Referências

- **Código**: `src/guardian-panopticon/`
- **Testes**: `Project_Documentations/02_Testing/00_unit/src/guardian-panopticon/`
- **API**: `src/api/`

---

> **Guardian Panopticon** - _O Olho que Tudo Vê_ 👁️
