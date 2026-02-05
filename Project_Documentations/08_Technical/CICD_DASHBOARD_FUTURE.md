# CI/CD Pipeline Dashboard - Future Implementations

## 📋 Overview

This document outlines future implementation options for the CI/CD Pipeline Dashboard beyond the current static HTML version.

---

## Option 2: Next.js Integration with Panopticon

### Description

Integrate the CI/CD Pipeline Dashboard into the existing **Guardian Panopticon** Next.js application for a unified, server-side rendered experience with real-time data.

### Architecture

```
src/guardian-panopticon/
├── app/
│   └── cicd/
│       ├── page.tsx              # Main CI/CD dashboard page
│       ├── layout.tsx            # CI/CD-specific layout
│       └── components/
│           ├── PipelineFlow.tsx  # Pipeline stage visualization
│           ├── ReleaseHistory.tsx # Release table with pagination
│           ├── TrustGauge.tsx    # SVG trust score gauge
│           └── ComponentGrid.tsx # Container status cards
├── lib/
│   └── cicd/
│       ├── api.ts               # API calls to backend
│       └── types.ts             # TypeScript interfaces
└── hooks/
    └── useCICDData.ts           # SWR hook for real-time data
```

### Technical Requirements

- **Framework**: Next.js 14+ (App Router)
- **State**: SWR for data fetching with real-time refresh
- **Styling**: Tailwind CSS with custom Synthwave theme
- **Components**: Radix UI for accessible primitives

### API Endpoints Required

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/cicd/version` | GET | Current VERSION file content |
| `/api/cicd/releases` | GET | Release history from MongoDB |
| `/api/cicd/components` | GET | Container registry status |
| `/api/cicd/promote` | POST | Trigger RC → Production |
| `/api/cicd/build` | POST | Trigger new build |

### Estimated Effort

- **Setup**: 2-3 hours
- **Components**: 4-6 hours
- **API Integration**: 3-4 hours
- **Testing**: 2 hours
- **Total**: ~12-15 hours

### Dependencies

```json
{
  "dependencies": {
    "swr": "^2.2.0",
    "@radix-ui/react-dialog": "^1.0.5",
    "recharts": "^2.8.0"
  }
}
```

---

## Option 3: TUI Terminal Dashboard (Bubble Tea)

### Description

Add a CI/CD Pipeline view to the existing **Guardian CLI TUI** built with Bubble Tea (Go) for terminal-native operations.

### Architecture

```
cmd/guardian/tui/
├── cicd/
│   ├── model.go          # Main CI/CD model
│   ├── view.go           # Render pipeline view
│   ├── update.go         # Handle keyboard/events
│   ├── components/
│   │   ├── pipeline.go   # Pipeline ASCII art
│   │   ├── releases.go   # Release table
│   │   └── status.go     # Component status
│   └── api/
│       └── client.go     # API client for version data
```

### ASCII Pipeline Visualization

```
┌─────────────────────── GUARDIAN CI/CD PIPELINE ───────────────────────┐
│                                                                        │
│   ┌─────────┐     ┌─────────┐     ┌─────────┐     ┌─────────────┐    │
│   │  BUILD  │ ──▶ │  TEST   │ ──▶ │  ISIS   │ ──▶ │ TERRA FIRMA │    │
│   │   ✅    │     │  17/17  │     │  🌙 RC  │     │    ⏳       │    │
│   └─────────┘     └─────────┘     └─────────┘     └─────────────┘    │
│                                                                        │
│   Version: 3.7.0  │  Components: 8/8  │  Trust: 90%                   │
└────────────────────────────────────────────────────────────────────────┘

[p] Promote  [b] Build  [r] Refresh  [q] Quit
```

### Technical Requirements

- **Framework**: Bubble Tea (Go)
- **Styling**: Lipgloss for TUI styling
- **Table**: Bubble Table component
- **API**: HTTP client to backend

### Key Features

| Feature | Keybinding | Description |
|---------|------------|-------------|
| Promote | `p` | Promote RC to production |
| Build | `b` | Trigger new build |
| Refresh | `r` | Refresh data from API |
| Details | `Enter` | Show release details |
| Navigate | `↑/↓` | Navigate release list |

### Estimated Effort

- **Model Setup**: 2-3 hours
- **Views**: 3-4 hours
- **API Client**: 2 hours
- **Keybindings**: 1 hour
- **Testing**: 2 hours
- **Total**: ~10-12 hours

### Dependencies

```go
require (
    github.com/charmbracelet/bubbletea v0.25.0
    github.com/charmbracelet/lipgloss v0.9.1
    github.com/charmbracelet/bubbles v0.18.0
)
```

---

## Comparison Matrix

| Feature | Static HTML | Next.js | TUI (Go) |
|---------|-------------|---------|----------|
| Real-time data | ❌ Manual | ✅ SWR | ✅ Poll |
| Authentication | ❌ None | ✅ OAuth | ✅ CLI |
| Server access | Browser | Browser | Terminal |
| Offline mode | ✅ Yes | ❌ No | ✅ Cached |
| Mobile friendly | ✅ Yes | ✅ Yes | ❌ No |
| Keyboard nav | ⚠️ Limited | ⚠️ Limited | ✅ Full |
| Deploy effort | 🟢 Low | 🟡 Medium | 🟡 Medium |

---

## Recommendation

1. **Current State**: Use static HTML for immediate visualization
2. **Phase 2**: Implement TUI for DevOps terminal workflows
3. **Phase 3**: Integrate Next.js for unified Panopticon experience

---

## Related Files

- [cicd_pipeline_dashboard.html](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/static/dashboards/cicd_pipeline_dashboard.html)
- [SEMVER_GUIDE.md](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/Project_Documentations/08_Technical/SEMVER_GUIDE.md)
- Guardian Panopticon: `src/guardian-panopticon/`
- Guardian TUI: `cmd/guardian/tui/`
