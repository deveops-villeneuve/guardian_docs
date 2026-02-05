---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_f00466_15_Knowledge_06_IDENTITY_MODULE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_06_IDENTITY_MODULE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 06 Identity Module

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_06_IDENTITY_MODULE.md`*

---

# 06 - Identity DNA Module (Phase 4)

> AI/LLM-optimized documentation for the Identity Controller system

## Overview

The Identity DNA module implements the **Main Line of Privileges** - a linear trust path from lowest to highest privilege. It provides policy generation, ephemeral token management, and emergency intervention capabilities.

## Trust Levels (Main Line)

| # | Profile | Trust | Duration | Key Capability |
|---|---------|-------|----------|----------------|
| 1 | ALM | Audit | 1h | Read-only dashboards |
| 2 | SDLC | Developer | 1h | Write to Sandbox with tags |
| 3 | DevOps | Automator | 1h | STS AssumeRole |
| 4 | SRE | Reliability | 15m | Break-glass intervention |
| 5 | ADMIN | Architect | 15m | Full control + MFA |

## File Structure

```
src/guardian_agent/ai_agent/
├── cells/
│   └── identity/
│       ├── profile_registry.py      # SSOT for Main Line
│       ├── identity_controller.py   # Policy generation
│       ├── sts_token_manager.py     # Ephemeral tokens
│       └── break_glass_protocol.py  # Emergency intervention
│
├── memory/
│   ├── episodic_memory.py           # Cause-effect learning
│   └── memory_consolidator.py       # Quality validation
│
└── remediation/
    └── preventive_rollback.py       # Atomic checkpoints
```

## Key Classes

### ProfileRegistry

```python
from guardian_agent.ai_agent.cells.identity import ProfileRegistry

profile = ProfileRegistry.get_profile("SDLC")
# Returns: IAMProfile(name="SDLC", trust_level=2, ...)

constraints = ProfileRegistry.get_constraints("DevOps")
# Returns: dict with allowed_services, denied_actions, etc.
```

### IdentityController

```python
from guardian_agent.ai_agent.cells.identity import IdentityController
from guardian_agent.ai_agent.memory import EpisodicMemory

memory = EpisodicMemory()
controller = IdentityController(memory=memory)

# Generate policy with risk-aware denies
policy = await controller.generate_scoped_policy(
    profile_name="SDLC",
    project="MyProject"
)
# Returns: IAM Policy JSON with dynamic denies based on history
```

### STSTokenManager

```python
from guardian_agent.ai_agent.cells.identity import STSTokenManager

sts_manager = STSTokenManager(sts_client=boto3_client, memory=memory)

session = await sts_manager.assume_role(
    profile_name="DevOps",
    project="deployment-123",
    account_id="123456789012"
)
# Returns: STSSession with temporary credentials
```

### Session (Biological Identity)

```go
// src/guardian_cli_go/internal/identity/session.go

type Session struct {
 SessionID   string
 UserID      string
 TrustScore  float64 // 1.0 (Newborn) -> 0.0 (Dead)
 LastActive  time.Time
}

// Biological Time Logic
// Trust decays by 0.1 every hour of inactivity.
// If TrustScore < 0.5, the "immune system" rejects the session.
func (s *Session) CalculateDecay() float64
```

## Integration Flow

```
FastPathDetector → ConflictArbiter → BreakGlassProtocol
                        ↓                    ↓
                  EpisodicMemory    BiologicalSession (TrustScore)
                        ↓                    ↓
               Risk-aware Denies    Entropy-based Revocation
```

## Security Features

| Feature | Implementation |
|---------|---------------|
| **ABAC Tags** | Required tags per profile (Environment, ManagedBy) |
| **ExternalId** | Confused deputy protection (`Guardian_Matrix_v4`) |
| **Session Tags** | CloudTrail correlation via `Guardian_Session_ID` |
| **Biological TTL** | TrustScore decays -0.1/hour of inactivity. |
| **Auto Rollback** | Checkpoint before every Break-Glass action |

## Test Commands

```bash
# Unit tests
pytest tests/unit/src/guardian_agent/ai_agent/cells/identity/ -vvv

# Go Identity tests
go test ./src/guardian_cli_go/internal/identity/...
```

## Related Modules

- `ai_agent/memory/` - Episodic memory for risk patterns
- `ai_agent/arbitration/` - ConflictArbiter (planned)
- `src/guardian_cli_go/internal/identity` - Biological Session Logic
