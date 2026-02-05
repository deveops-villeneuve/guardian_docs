---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_3cf9b0_README"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/frontend/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/01_Application_Layers/01_presentation/frontend/README.md`*

---

# Frontend Pages - Guardian Panopticon

> **Layer**: Presentation (01)
> **Technology**: Next.js 14 + React + TypeScript
> **Project**: `guardian-panopticon`

---

## Overview

Guardian Panopticon é o dashboard web do Guardian Agent Enterprise, construído com Next.js App Router e React. Oferece visualização em tempo real de segurança AWS, compliance e gerenciamento de decretos.

## Pages Structure

```
guardian-panopticon/src/app/
├── (dashboard)/
│   ├── page.tsx          # Dashboard principal
│   ├── layout.tsx        # Layout com sidebar
│   ├── ascension/        # Planos de assinatura
│   ├── compliance/       # Security compliance
│   ├── decrees/          # Gerenciamento de decretos
│   ├── shadcn/           # Componentes UI demo
│   └── topology/         # Visualização de topologia AWS
│       ├── page.tsx      # Topology templates
│       ├── dynamic/      # Dynamic topology view
│       └── dynamic2/     # Alternative topology view
└── layout.tsx            # Root layout
```

---

## Pages Documentation

### 📊 Dashboard (`/`)

**File**: `page.tsx` (333 lines)

Página principal com métricas consolidadas de segurança.

| Component | Description |
|-----------|-------------|
| `MetricCard` | Cards de métricas com ícones e cores |
| `AchievementBadge` | Badges de conquistas/gamificação |
| `DecreeStatus` | Status visual de decretos ativos |
| `PanopticonPage` | Página principal do dashboard |

**Features**:

- Compliance Score
- Threat Detection metrics
- Active Decrees status
- Real-time activity feed

---

### 📜 Decrees (`/decrees`)

**File**: `decrees/page.tsx` (235 lines)

Gerenciamento de decretos de soberania digital.

| Component | Description |
|-----------|-------------|
| `DecreesPage` | Lista de decretos com ações |
| `StatCard` | Cards de estatísticas de enforcement |

**Features**:

- CRUD de decretos
- Status: ACTIVE, ENFORCING, ARMED, PAUSED
- Actions: REMEDIATE, TERMINATE, ALERT
- Tiers: PRO, PREMIUM, ENTERPRISE

---

### 🛡️ Compliance (`/compliance`)

**File**: `compliance/page.tsx` (130 lines)

Dashboard de compliance de segurança.

| Component | Description |
|-----------|-------------|
| `ComplianceRadar` | Radar chart de compliance |
| `CVEQuickRef` | Referência rápida de CVEs |
| `CISBenchmarkCard` | CIS Benchmark controls |

**Frameworks**:

- CIS AWS Foundations
- CVE/NVD Database
- OWASP Top 10
- NIST/MITRE ATT&CK

---

### 👑 Ascension (`/ascension`)

**File**: `ascension/page.tsx` (298 lines)

Planos de assinatura e pricing.

| Tier | Name | Price |
|------|------|-------|
| DEMO | Ísis | Grátis |
| PRO | Ra | R$ 49/mês |
| PREMIUM | Horus | R$ 199/mês |
| ENTERPRISE | Maat | Custom |

**Components**:

- `AscensionPage` - Pricing cards
- `CheckoutForm` - Payment integration

---

### 🌐 Topology (`/topology`)

**File**: `topology/page.tsx` (299 lines)

Visualização de topologia AWS com ReactFlow.

| Component | Description |
|-----------|-------------|
| `TopologyFlow` | ReactFlow canvas |
| `ControlButton` | Controles de zoom/fit |
| `StatBadge` | Status badges |

**Categories**:

- 🖥️ Compute (EC2, Lambda)
- 💾 Storage (S3, EBS)
- 🗄️ Database (RDS, DynamoDB)
- 🌐 Network (VPC, Route53)
- 🔒 Security (IAM, KMS)
- 💰 Cost (FinOps)

---

## Tech Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Next.js | 14.x | App Router, SSR |
| React | 18.x | UI Components |
| TypeScript | 5.x | Type Safety |
| Framer Motion | 10.x | Animations |
| ReactFlow | 11.x | Topology Graph |
| Lucide React | - | Icons |
| Tailwind CSS | 3.x | Styling |
| shadcn/ui | - | UI Components |

---

## Design System

**Theme Colors**:

- `gold` - Primary accent (#FFD700)
- `void` - Dark background (#0a0a0a)
- `maat` - Success green (#00FF9D)
- `chaos` - Alert red (#FF4444)
- `holo` - Info blue (#00D4FF)

---

## Related Documentation

- `FRONTEND_IMPLEMENTATION_PLAN.md`
- [guardian-panopticon/README.md](../../../../../guardian-panopticon/README.md)

---

*Part of Guardian Agent Enterprise - Presentation Layer*
