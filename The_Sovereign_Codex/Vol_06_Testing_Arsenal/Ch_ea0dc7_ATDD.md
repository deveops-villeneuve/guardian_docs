---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_ea0dc7_ATDD"
original_path: "tests/unit/src/guardian_agent/ai_agent/memory/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/guardian_agent/ai_agent/memory/ATDD.md`*

---

# ATDD Specifications for Memory Module

> Guardian Agent Enterprise - Phase 4 Matrix Architecture
> Module: `src/guardian_agent/ai_agent/memory/`

## Overview

This module implements the **Episodic Memory** system for cause-effect learning and the **Memory Consolidator** for quality assurance of learned experiences.

---

## EpisodicMemory

### RemediationEpisode

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| EP01 | Record new episode | A remediation action was executed | `record_episode()` is called | Episode is stored in memory with correct hash |
| EP02 | Hash computation | Episode with resource_type and action | Hash is computed | Hash is 12-char MD5 prefix of "type:action" |
| EP03 | Memory limit enforcement | Memory has max_episodes | New episode is recorded | Oldest episodes are pruned |

### Side Effect Prediction

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SE01 | Predict from similar episodes | 5 episodes with same action, 3 have "ssh_stopped" | `predict_side_effects()` is called | "ssh_stopped" is returned (60% > 30% threshold) |
| SE02 | No similar episodes | No matching episodes in memory | `predict_side_effects()` is called | Empty list is returned |
| SE03 | Below threshold | 5 episodes, only 1 has "service_failed" | `predict_side_effects()` is called | "service_failed" is NOT returned (20% < 30%) |
| SE04 | Detailed prediction | Episodes with varying probabilities | `predict_side_effects_detailed()` | Returns PredictedSideEffect with probability |

### Episode Lookup

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| LK01 | Find by exact hash | Episode with hash "abc123" exists | `get_episode_by_hash("abc123")` | Returns the episode |
| LK02 | Hash not found | No episode with hash "xyz789" | `get_episode_by_hash("xyz789")` | Returns None |

---

## MemoryConsolidator

### Consolidation Cycle

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MC01 | Validate pending episodes | Episode older than 24h exists | `consolidate()` is called | Episode is validated |
| MC02 | Skip recent episodes | Episode is only 1h old | `consolidate()` is called | Episode is NOT validated yet |
| MC03 | Purge old episodes | Episode is 400 days old | `consolidate()` is called | Episode is purged |

### Validation Results

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| VR01 | Validated episode | Security Hub clean, GuardDuty clean | Episode is validated | status = VALIDATED, episode.verified = True |
| VR02 | Invalidated by Security Hub | New findings detected | Episode is validated | status = INVALIDATED, logged as false success |
| VR03 | Invalidated by GuardDuty | Alerts detected | Episode is validated | status = INVALIDATED, logged as false success |
| VR04 | Pending (low confidence) | No external validators | Episode is validated | status = PENDING (base confidence 0.5 < 0.8) |

### False Success Pattern Detection

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| FP01 | Pattern detected | 3+ invalidated episodes with same (resource_type, action) | `_detect_false_success_patterns()` | Error logged with pattern details |
| FP02 | No pattern | Only 2 similar invalidated episodes | `_detect_false_success_patterns()` | No error logged |
| FP03 | Blocked combinations | 3+ failures for (iam_role, revoke) | `get_blocked_combinations()` | Returns [("iam_role", "revoke")] |

### State Consistency

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SC01 | Consistent state | action="revoke_permissions", post_state has "permissions_revoked"=True | Verify consistency | Returns True |
| SC02 | Inconsistent state | action="revoke_permissions", post_state missing key | Verify consistency | Returns False (uses _error check) |
| SC03 | Error marker | post_state has "_error"=True | Verify consistency | Returns False |

---

## External Validators

### SecurityHubValidator

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| SH01 | No client | client=None | `check_for_new_findings()` | Returns {"no_new_findings": True} |
| SH02 | Clean findings | Client returns no findings | `check_for_new_findings()` | Returns {"no_new_findings": True} |
| SH03 | New findings | Client returns findings | `check_for_new_findings()` | Returns {"no_new_findings": False, "findings": [...]} |

### GuardDutyValidator

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| GD01 | No client | client=None | `check_for_alerts()` | Returns {"no_alerts": True} |
| GD02 | Clean alerts | Client returns no alerts | `check_for_alerts()` | Returns {"no_alerts": True} |
| GD03 | New alerts | Client returns alerts | `check_for_alerts()` | Returns {"no_alerts": False, "alerts": [...]} |

---

## Test Markers

All tests should use the `@pytest.mark.atdd("SCENARIO_ID")` decorator:

```python
@pytest.mark.atdd("EP01")
async def test_record_new_episode():
    """Test recording a new remediation episode."""
    memory = EpisodicMemory()
    episode = RemediationEpisode(
        resource_type="ec2",
        action_taken="revoke_permissions",
        pre_state={"permissions": ["admin"]},
        post_state={"permissions_revoked": True},
        side_effects=[],
        success=True,
        timestamp=datetime.utcnow(),
    )

    memory.record_episode(episode)

    assert len(memory.episodes) == 1
    assert memory.episodes[0].context_hash == episode.context_hash
```

---

## Performance Requirements

| Component | Operation | Target |
|-----------|-----------|--------|
| EpisodicMemory | `predict_side_effects()` | < 10ms |
| MemoryConsolidator | Full cycle | < 30s |
| External Validators | Each check | < 5s |

---

## References

- [memory_consolidator.py](file:///home/villeneuve/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/memory/memory_consolidator.py)
- [episodic_memory.py](file:///home/villeneuve/Github/guardian_agent_enterprise/src/guardian_agent/ai_agent/memory/episodic_memory.py)
- [.cursorrules](file:///home/villeneuve/Github/guardian_agent_enterprise/.cursorrules) - Testing Standards (Rule 15)
