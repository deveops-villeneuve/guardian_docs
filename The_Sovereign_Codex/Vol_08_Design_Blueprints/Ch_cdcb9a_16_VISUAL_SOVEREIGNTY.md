---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_cdcb9a_16_VISUAL_SOVEREIGNTY"
original_path: "Project_Documentations/05_Design/16_VISUAL_SOVEREIGNTY.md"
migration_date: "2026-01-31"
---

# 16 Visual Sovereignty

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/16_VISUAL_SOVEREIGNTY.md`*

---

# 16. The Panopticon: Visual Sovereignty (Phase 11)

> "The Architect does not just read code; he sees the construct."

## 1. Overview
The "Panopticon" represents the transition of the Guardian Agent from a pure CLI tool to a visual Command & Control center. While the terminal remains the seat of power ("The Supreme Command"), the Dashboard provides the "God's Eye View" necessary for complex matrix visualization, cost projection, and real-time audit streaming.

## 2. Architecture: "The Prudent Bootstrap"

To avoid feature creep, Phase 11 is defined as an **Infrastructure Bootstrap**. The `guardian-cli` acts as the lifecycle manager for the dashboard, ensuring the visual layer remains subservient to the core binary.

### 2.1 The Stack
- **Frontend**: Next.js 14 (App Router)
- **Styling**: TailwindCSS (Custom "Neon-Glass" Design System)
- **State**: React Query / Zustand
- **Visualization**: D3.js (Graphs), Recharts (Metrics)
- **Transport**: WebSocket (FastAPI Gateway upgrade)

## 3. Core Modules

### 3.1 The Oculus (Frontend Core)
- **Location**: `infrastructure/dashboard`
- **Scaffolding**: Automated via `create-next-app`.
- **Aesthetic**: Dark Mode by default, blur-backdrop overlays, vibrant semantic colors (Green=Secure, Red=Critical, Amber=Warning).
- **Auth**: Zero-Trust integration. The Dashboard shares the authentication state of the API Gateway via HTTPOnly cookies issued by `/auth/login`.

### 3.2 The Nerve (Real-Time Link)
The "Nerve" upgrades the API Gateway to support full-duplex communication.
- **Protocol**: `ws://localhost:8000/v1/stream`
- **Channels**:
    - `audit`: Live pipe of `admin audit` logs.
    - `scan`: Real-time progress bars for long-running scans.
    - `matrix`: Live topology updates.

### 3.3 The Map (Visualization)
A node-link visualization of the Identity Graph and Cloud Topology.
- **Nodes**: Users, Groups, Roles, Resources (Buckets, Instances).
- **Edges**: Permissions, Traffic Flows, Attack Paths.
- **Goal**: Allow the Architect to visually trace a "BreakGlass" event's impact radius.

### 3.4 The Console (Web Terminal)
Embedding `xterm.js` into the browser allows the Architect to execute `guardian-cli` commands without leaving the dashboard, creating a unified seamless verification loop.

## 4. CLI Implementation (`guardian-cli`)

The Go binary gains a new domain `dashboard`:

```go
// cmd/guardian-cli/commands/dashboard.go

func DashboardInit() {
    // 1. Check for Node.js/npm
    // 2. Clone/Scaffold 'infrastructure/dashboard'
    // 3. Install dependencies
}

func DashboardStart() {
    // 1. Check if initialized
    // 2. Run 'npm run dev'
    // 3. Open http://localhost:3000
}
```

## 5. Security Model
The Dashboard is **NOT** a separate SaaS. It is a local interface for the local Guardian Agent. It runs on `localhost` and binds to the authenticated user's session. It does not expose ports to the public internet.
