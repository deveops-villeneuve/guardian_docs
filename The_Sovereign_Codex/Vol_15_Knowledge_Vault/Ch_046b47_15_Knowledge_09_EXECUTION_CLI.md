---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_046b47_15_Knowledge_09_EXECUTION_CLI"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_09_EXECUTION_CLI.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 09 Execution Cli

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_09_EXECUTION_CLI.md`*

---

# 09 - Execution Cell & CLI Shell

> LLM Notebook Context | Phase 4 Matrix | Release 07 | January 2026

## Purpose

This document covers the ShadowExecutor (sandbox simulation) and
the AgentInteractiveShell (CLI REPL for natural language intents).

---

## ShadowExecutor

**Location**: `src/guardian_agent/ai_agent/cells/execution/shadow_executor.py`

### Purpose

Simulate remediation actions in sandbox before production.
"Test the cure before applying to the patient."

### Key Classes

```python
class ShadowExecutor:
    async def simulate(resource_id, action, context) -> SimulationResult

@dataclass
class SimulationResult:
    status: SimulationStatus  # SUCCESS, FAILED, BLOCKED
    baseline_score: float
    projected_score: float
    improvement: float
    side_effects: list[SideEffect]
    can_auto_deploy: bool
```

### Auto-Deploy Criteria

- Improvement ≥ 5 points
- Projected score ≥ 80
- Zero side effects

### Side Effect Detection

- **CLOSE_PORT 443/80**: CRITICAL outage risk
- **REVOKE AdministratorAccess**: HIGH permission risk

---

## NetworkCellController

**Location**: `src/guardian_agent/ai_agent/cells/network/network_cell_controller.py`

### Actions Supported

| Action | Description |
|--------|-------------|
| RESTRICT_INGRESS | Restrict inbound traffic |
| BLOCK_IP | Block malicious IP |
| ENABLE_FLOW_LOGS | Enable VPC flow logs |

### Critical Ports Protected

22, 3389, 80, 443, 8080, 3306, 5432

---

## DataCellController

**Location**: `src/guardian_agent/ai_agent/cells/data/data_cell_controller.py`

### Actions Supported

| Action | Description |
|--------|-------------|
| ENFORCE_ENCRYPTION | Force S3/EBS encryption |
| BLOCK_PUBLIC_ACCESS | Block public S3 access |
| ROTATE_KEY | Rotate KMS key |
| ROTATE_SECRET | Rotate Secrets Manager |

---

## AgentInteractiveShell

**Location**: `src/cli/agent_interactive_shell.py`

### Purpose

REPL interface with session context for natural language
infrastructure commands.

### Commands

```text
matrix> !scan ec2          # Run security scan
matrix> !simulate <intent> # Simulate remediation
matrix> !status            # Show system status
matrix> !help              # Show commands
matrix> exit               # Exit shell
```

### Natural Language Mode

```text
matrix> Restrict access to the audit bucket
🧠 Analyzing intent...
🤖 Guardian: This requires S3 bucket policy change.
🧪 Simulating... Score: 70 → 95 (+25)
⚠️ Apply to production? (y/n):
```

---

## Integration Flow

```mermaid
graph TD
    User[User Intent] --> Shell[AgentInteractiveShell CLI]
    Shell --> LLM[LLMInterface analyze intent]
    LLM --> Controller[CellController select: Network/Data/Identity]
    Controller --> Arbiter[ConflictArbiter Policy B validation]
    Arbiter --> Shadow[ShadowExecutor simulate]
    Shadow -->|If approved| Execute[BreakGlassProtocol execute]
```

---

## Test Commands

```bash
# ShadowExecutor tests
pytest tests/unit/src/guardian_agent/ai_agent/cells/execution/ -v

# Network/Data cells
pytest tests/unit/src/guardian_agent/ai_agent/cells/network/ -v
pytest tests/unit/src/guardian_agent/ai_agent/cells/data/ -v

# Health check
python scripts/ops/matrix_health_check.py
```

---

## Key Files

| File | Lines | Purpose |
|------|-------|---------|
| shadow_executor.py | 229 | Sandbox simulation |
| network_cell_controller.py | 200 | VPC/SG/WAF |
| data_cell_controller.py | 220 | S3/KMS/Secrets |

### 4. Ledger (Neural Core) Integration

**Location**: `guardian_cli_go/cmd/guardian-cli/scan_run.go`

Every scan now triggers the **Consciousness Hook**:

1. **Scan**: Discovery of AWS resources.
2. **Ingest**: `ledger.IngestDiscovery()` is called asynchronously.
3. **Value**: `ledger.ValuationEngine` calculates `RevenueAtRisk` (Oracle).

#### Ledger Commands

```bash
guardian ledger init       # Initialize schema ("Fertilize Soil")
guardian ledger list-apps  # See valuation (R$/hour)
```

---

## Go CLI & Platform Identity (Phase 6)

### 1. Auth Command

**Location**: `guardian_cli_go/cmd/guardian-cli/commands/auth.go`

- Implements device flow / token exchange.
- Persists credentials to `~/.guardian/config/hosts.yml`.

### 2. MockSandbox & Gatekeeper

**Location**: `guardian_cli_go/internal/sandbox/mock_provider.go`
**Logic**: `guardian_cli_go/cmd/guardian-cli/main.go`

The Go CLI intercepts execution before calling Python/AWS:

1. **Check Tier**: Is user `demo`?
2. **Divert**: If demo, call `sandbox.GetMockResult(service)`.
3. **Simulate**: Return deterministic JSON finding without network calls.

**Sandbox Benefit**:

- Zero latency
- Safe for non-customers
- Demonstrates value immediately

### 3. ISIS Scenario Management (Guardian Arena)

**Location**: `guardian_cli_go/cmd/guardian-cli/isis_cmd.go`

Controls the Hybrid LocalStack environment.

```bash
guardian-cli isis scenario list
guardian-cli isis scenario start open-door
guardian-cli isis api health
```
