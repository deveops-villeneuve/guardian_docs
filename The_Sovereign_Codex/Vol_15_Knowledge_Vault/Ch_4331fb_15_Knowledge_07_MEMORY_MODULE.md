---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_4331fb_15_Knowledge_07_MEMORY_MODULE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_07_MEMORY_MODULE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 07 Memory Module

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_07_MEMORY_MODULE.md`*

---

# 07 - Memory Module (Phase 4)

> AI/LLM-optimized documentation for the Episodic Memory system

## Overview

The Memory module provides **technical cause-effect learning** for the Guardian Agent. Unlike conversational memory, this learns from remediation outcomes to predict side effects.

## Key Concept

```
Before: "I closed port 22 on this EC2"
After:  "SSH service failed on Lambda X"
Learning: "Closing port 22 affects Lambda X" (stored as episode)
```

## File Structure

```
src/guardian_agent/ai_agent/memory/
├── episodic_memory.py        # Cause-effect learning (223 lines)
├── memory_consolidator.py    # Quality validation (222 lines)
├── validation_types.py       # Result types (38 lines)
└── external_validators.py    # AWS integrations (126 lines)
```

## Key Classes

### EpisodicMemory
```python
from guardian_agent.ai_agent.memory import EpisodicMemory, RemediationEpisode

memory = EpisodicMemory()

# Record a remediation episode
episode = RemediationEpisode(
    resource_type="ec2_instance",
    action_taken="revoke_permissions",
    pre_state={"permissions": ["admin"]},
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

### MemoryConsolidator
```python
from guardian_agent.ai_agent.memory import MemoryConsolidator

consolidator = MemoryConsolidator(
    episodic_memory=memory,
    security_hub_client=boto3.client('securityhub'),
    guardduty_client=boto3.client('guardduty')
)

# Run consolidation (validates episodes after 24h)
stats = await consolidator.consolidate()
# Returns: {"validated": 10, "invalidated": 2, "purged": 5}

# Check for blocked combinations (3+ failures)
blocked = consolidator.get_blocked_combinations()
# Returns: [("ec2_instance", "terminate")]
```

## Validation Flow

```
Episode Created → 24h Observation → External Validation → Verified/Invalidated
                                          ↓
                           Security Hub + GuardDuty Check
                                          ↓
                           False Success Pattern Detection
```

## Critical Features

| Feature | Purpose |
|---------|---------|
| **24h Delay** | Detect delayed side effects |
| **External Validation** | Cross-reference Security Hub/GuardDuty |
| **Pattern Detection** | Block combinations with 3+ failures |
| **Automatic Purge** | Remove episodes older than 365 days |

## Test Commands

```bash
pytest tests/unit/src/guardian_agent/ai_agent/memory/ -vvv --cov
```

## Integration Points

- `IdentityController` - Uses memory for risk-aware policy generation
- `STSTokenManager` - Adjusts token TTL based on risk patterns
- `BreakGlassProtocol` - Records interventions for learning

## ATDD Specifications

See `tests/unit/src/guardian_agent/ai_agent/memory/ATDD.md` for test scenarios.
