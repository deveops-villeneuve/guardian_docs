---
codex: Guardian Agent Enterprise
volume: "Vol_10_Component_Atlas"
volume_title: "Atlas de Componentes"
chapter_id: "Ch_a5c885_MEMORY_MODULE"
original_path: "Project_Documentations/07_Components/MEMORY_MODULE.md"
migration_date: "2026-01-31"
---

# Memory Module

> *From 🗺️ Atlas de Componentes | Source: `Project_Documentations/07_Components/MEMORY_MODULE.md`*

---

# Memory Module - Technical Documentation

> Guardian Agent Enterprise - Phase 4 Matrix Architecture
> Module: `src/guardian_agent/ai_agent/memory/`

## Purpose

The Memory module provides **technical cause-effect learning** for the Guardian Agent, enabling it to predict side effects of remediation actions based on historical experience. This is fundamentally different from conversational memory (`ConversationMemory`) which stores chat context.

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                     Memory System                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌─────────────────┐       ┌─────────────────────────────────┐  │
│  │ EpisodicMemory  │◀─────▶│     MemoryConsolidator          │  │
│  │                 │       │                                  │  │
│  │ • Record        │       │ • Validate after 24h            │  │
│  │ • Predict       │       │ • Cross-reference Security Hub  │  │
│  │ • Lookup        │       │ • Cross-reference GuardDuty     │  │
│  └────────┬────────┘       │ • Detect false success patterns │  │
│           │                └─────────────────────────────────┘  │
│           │                                                      │
│           ▼                                                      │
│  ┌─────────────────┐                                            │
│  │ RemediationEpisode                                           │
│  │                 │       ┌─────────────────────────────────┐  │
│  │ • resource_type │       │    External Validators          │  │
│  │ • action_taken  │       │                                  │  │
│  │ • pre_state     │       │ • SecurityHubValidator          │  │
│  │ • post_state    │       │ • GuardDutyValidator            │  │
│  │ • side_effects  │       │ • StateConsistencyValidator     │  │
│  │ • success       │       └─────────────────────────────────┘  │
│  │ • context_hash  │                                            │
│  └─────────────────┘                                            │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

## Components

### 1. EpisodicMemory

The core memory store for remediation experiences.

**File**: `episodic_memory.py` (223 lines)

**Key Features**:
- Records remediation episodes with pre/post states
- Predicts side effects based on historical patterns
- Uses MD5 hash for efficient episode lookup
- Maintains memory limit (default: 10,000 episodes)

**Usage**:

```python
from guardian_agent.ai_agent.memory import EpisodicMemory, RemediationEpisode

memory = EpisodicMemory()

# Record a remediation episode
episode = RemediationEpisode(
    resource_type="ec2_instance",
    action_taken="revoke_permissions",
    pre_state={"permissions": ["admin", "readonly"]},
    post_state={"permissions_revoked": True},
    side_effects=["lambda_x_failed"],
    success=True,
    timestamp=datetime.utcnow(),
)
memory.record_episode(episode)

# Predict side effects for similar action
predicted = memory.predict_side_effects("ec2_instance", "revoke_permissions")
# Returns: ["lambda_x_failed"] if occurred in >30% of similar episodes
```

### 2. MemoryConsolidator

Validates episodic memory quality to prevent "false success" contamination.

**File**: `memory_consolidator.py` (222 lines)

**Key Features**:
- 24h observation period before validating episodes
- Cross-references with AWS Security Hub and GuardDuty
- Detects recurring false success patterns
- Purges old episodes (>365 days)

**Critical Importance**:
> [!WARNING]
> This is the **most critical and least visible** component of the learning system. If it fails to detect false successes, the system will repeat mistakes.

**Usage**:

```python
from guardian_agent.ai_agent.memory import MemoryConsolidator

consolidator = MemoryConsolidator(
    episodic_memory=memory,
    security_hub_client=boto3.client('securityhub'),
    guardduty_client=boto3.client('guardduty'),
)

# Run consolidation cycle (should be scheduled daily)
stats = await consolidator.consolidate()
# Returns: {"validated": 10, "invalidated": 2, "purged": 5, ...}

# Check for combinations that should be blocked
blocked = consolidator.get_blocked_combinations()
# Returns: [("ec2_instance", "terminate")] if 3+ false successes
```

### 3. ValidationTypes

Data classes for validation results.

**File**: `validation_types.py` (38 lines)

**Exports**:
- `ValidationStatus` - Enum: PENDING, VALIDATED, INVALIDATED, EXPIRED
- `ValidationResult` - Dataclass with validation outcome

### 4. ExternalValidators

AWS integrations for episode validation.

**File**: `external_validators.py` (126 lines)

**Classes**:
- `SecurityHubValidator` - Checks for new findings after remediation
- `GuardDutyValidator` - Checks for security alerts after remediation
- `StateConsistencyValidator` - Validates post-remediation state

## Integration with ConflictArbiter

The Memory module feeds into the `ConflictArbiter` to inform decisions:

```python
from guardian_agent.ai_agent.memory import EpisodicMemory
from guardian_agent.ai_agent.arbitration import ConflictArbiter

memory = EpisodicMemory()
arbiter = ConflictArbiter(memory=memory, policy=ArbiterPolicy.AI_PREVAILS_HIGH_CONFIDENCE)

# During decision making, arbiter consults memory
decision = await arbiter.decide(ai_result, compliance_result, resource_type="iam_role")
# decision.side_effects_predicted contains predicted side effects from memory
```

## Consolidation Schedule

The `MemoryConsolidator` should be scheduled to run periodically:

```python
# Recommended: Run every 6 hours
import asyncio

async def consolidation_job():
    while True:
        stats = await consolidator.consolidate()
        logger.info(f"Memory consolidation: {stats}")
        await asyncio.sleep(6 * 3600)  # 6 hours
```

## Monitoring

Key metrics to monitor:

| Metric | Alert Threshold | Description |
|--------|-----------------|-------------|
| `validation_rate` | < 0.7 | Too many episodes being invalidated |
| `false_success_patterns` | > 0 | Patterns detected that need attention |
| `memory_usage_pct` | > 90% | Memory approaching limit |

## Database Persistence

Episodes can be persisted to MongoDB:

```python
from guardian_agent.database import DatabaseManager

db = DatabaseManager()
memory = EpisodicMemory(db_manager=db)

# Episodes automatically saved to "remediation_episodes" collection
```

## Error Handling

All external validations fail-open to avoid blocking consolidation:

```python
# If Security Hub check fails, assume clean
try:
    result = await self._check_security_hub(episode)
except Exception:
    return {"no_new_findings": True, "findings": []}
```

## File Summary

| File | Lines | Purpose |
|------|-------|---------|
| `__init__.py` | 30 | Module exports |
| `episodic_memory.py` | 223 | Core memory store |
| `memory_consolidator.py` | 222 | Validation engine |
| `validation_types.py` | 38 | Data types |
| `external_validators.py` | 126 | AWS integrations |
| **Total** | **639** | |

All files comply with **Rule 13** (< 250 lines per file).

## References

- `05_MATRIX_ARCHITECTURE_PHASE4.md` - Full architecture
- `ATDD.md` - Test specifications
- `.cursorrules` - Code standards
