---
codex: Guardian Agent Enterprise
volume: "Vol_02_Neural_Core"
volume_title: "A Mente da Máquina"
chapter_id: "Ch_be9886_SHADOW_EXECUTOR_ARCHITECTURE"
original_path: "Project_Documentations/07_Neural_Core/SHADOW_EXECUTOR_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# Shadow Executor Architecture

> *From 📗 A Mente da Máquina | Source: `Project_Documentations/07_Neural_Core/SHADOW_EXECUTOR_ARCHITECTURE.md`*

---

# Shadow Executor Architecture

## Overview

The Shadow Executor is a **sandbox remediation simulator** that tests remediation actions in an isolated environment before production deployment.

---

## Current State (v1.0)

### Location

`src/guardian_agent/ai_agent/cells/execution/shadow_executor.py` (251 lines)

### Capabilities

| Feature | Status |
|---------|--------|
| Simulation Engine | ✅ |
| Side Effect Detection | ✅ |
| Compliance Scoring | ✅ |
| Auto-Deploy Logic | ✅ |
| Stats Tracking | ✅ |
| Unit Tests | ✅ (12 tests) |

---

## Architecture

```text
┌─────────────────────────────────────────────────────┐
│                   ShadowExecutor                     │
├─────────────────────────────────────────────────────┤
│                                                      │
│  ┌──────────────┐    ┌──────────────┐               │
│  │   Baseline   │    │  Projected   │               │
│  │    Score     │───►│    Score     │               │
│  └──────────────┘    └──────────────┘               │
│         │                    │                       │
│         └───────┬────────────┘                       │
│                 ▼                                    │
│  ┌──────────────────────────────┐                   │
│  │  Side Effect Detection       │                   │
│  │  - Critical Ports (80,443)   │                   │
│  │  - IAM Policy Changes        │                   │
│  └──────────────────────────────┘                   │
│                 │                                    │
│                 ▼                                    │
│  ┌──────────────────────────────┐                   │
│  │  Auto-Deploy Decision        │                   │
│  │  - Improvement > 5 points    │                   │
│  │  - No side effects           │                   │
│  │  - Projected > 80            │                   │
│  └──────────────────────────────┘                   │
│                                                      │
└─────────────────────────────────────────────────────┘
```

---

## v2.0 Roadmap (Sprint 3-4)

### 1. Action Registry Pattern

```python
class ActionRegistry:
    """Registry of available remediation actions."""
    
    actions: dict[str, RemediationAction]
    
    def register(self, action: RemediationAction)
    def get(self, action_type: str) -> RemediationAction
    def execute(self, action_type: str, params: dict) -> ExecutionResult
```

### 2. AWS Actions (Sprint 3)

| Action | Service | Risk |
|--------|---------|------|
| CloseSecurityGroupPort | EC2 | HIGH |
| EnableS3Encryption | S3 | LOW |
| BlockPublicAccess | S3 | MEDIUM |
| RevokeIAMPolicy | IAM | CRITICAL |

### 3. Approval Workflow (Sprint 4)

```mermaid
stateDiagram-v2
    [*] --> Pending
    Pending --> Approved: Human Approval
    Pending --> Rejected: Timeout/Deny
    Approved --> Executing
    Executing --> Success
    Executing --> RolledBack: Error
    Success --> [*]
    RolledBack --> [*]
```

### 4. Rollback Engine

- Capture pre-execution state
- Store in MongoDB
- Auto-rollback on failure
- Manual rollback via API

### 5. Audit Trail Schema

```json
{
  "id": "EXEC-001",
  "timestamp": "2026-01-26T03:30:00Z",
  "action_type": "CLOSE_PORT",
  "resource": "sg-123",
  "params": {"port": 3389},
  "executor": "auto|human",
  "approval": {"by": "user@email", "at": "..."},
  "result": "SUCCESS|FAILED|ROLLED_BACK",
  "pre_state": {},
  "post_state": {},
  "rollback_available": true
}
```

---

## Integration Points

| Component | Integration |
|-----------|-------------|
| Vertex Oracle | Generates remediation suggestions |
| Telegram Bot | Approval buttons |
| MongoDB | Audit trail storage |
| Redis | State caching |

---

Document: Sprint 2 Design Phase
