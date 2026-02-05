---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_c560c6_15_Knowledge_08_MATRIX_CORE"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_08_MATRIX_CORE.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 08 Matrix Core

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_08_MATRIX_CORE.md`*

---

# 08 - Matrix Core Components

> ConflictArbiter, FastPathDetector, and CellController documentation

## Overview

These components form the decision-making core of the Matrix Architecture:
- **ConflictArbiter**: Resolves AI vs Rules conflicts
- **FastPathDetector**: Critical attack detection < 100ms
- **CellController**: Multi-cell orchestration

## File Structure

```
src/guardian_agent/ai_agent/
├── arbitration/
│   └── conflict_arbiter.py   # Policy B: AI wins > 0.9
│
├── fast_path/
│   └── fast_path_detector.py # Top 10 MITRE signatures
│
└── cells/
    └── cell_controller.py    # Message routing
```

## ConflictArbiter (Policy B)

```python
from guardian_agent.ai_agent.arbitration import ConflictArbiter, DecisionOutcome

arbiter = ConflictArbiter(memory=memory)

result = await arbiter.arbitrate(
    ai_recommendation=DecisionOutcome.ALLOW,
    ai_confidence=0.95,  # > 0.9 = AI wins
    rules_recommendation=DecisionOutcome.DENY,
    context={"resource": "sg-12345"}
)
# result.source = DecisionSource.AI (confidence above threshold)
```

### Decision Logic:
| AI Confidence | Outcome |
|---------------|---------|
| >= 0.90 | AI wins |
| 0.70 - 0.89 | Sandbox |
| < 0.70 | Rules win |

## FastPathDetector (< 100ms SLA)

```python
from guardian_agent.ai_agent.fast_path import FastPathDetector

detector = FastPathDetector()

# Detect attack patterns
result = detector.detect({
    "eventName": "AttachUserPolicy",
    "policyArn": "AdministratorAccess"
})
# result.matched = True
# result.category = AttackCategory.PRIVILEGE_ESCALATION
# result.severity = ThreatSeverity.CRITICAL
```

### Top 10 MITRE Signatures:
| ID | Name | MITRE |
|----|------|-------|
| FP-001 | IAM Admin Policy | T1098 |
| FP-002 | Root Account Usage | T1078.004 |
| FP-003 | Access Key Creation | T1528 |
| FP-004 | Security Group Wide Open | T1562.007 |
| FP-005 | S3 Public Bucket | T1530 |
| FP-006 | CloudTrail Disabled | T1562.008 |
| FP-007 | EC2 Metadata Access | T1552.005 |
| FP-008 | KMS Key Deletion | T1485 |
| FP-009 | Cross-Account AssumeRole | T1550.001 |
| FP-010 | Lambda Backdoor | T1547 |

## CellController (Orchestration)

```python
from guardian_agent.ai_agent.cells import CellController, CellType

controller = CellController(
    arbiter=arbiter,
    fast_path=detector,
    memory=memory
)

# Register cells
controller.register_cell(identity_cell)
controller.register_cell(network_cell)

# Process event
response = await controller.process_event({
    "eventName": "AttachUserPolicy",
    "userIdentity": {"type": "IAMUser"}
})
```

## Test Commands

```bash
# Arbiter tests
pytest tests/unit/src/guardian_agent/ai_agent/arbitration/ -v

# FastPath tests
pytest tests/unit/src/guardian_agent/ai_agent/fast_path/ -v
```

## Integration Flow

```
Event → FastPath → [Match?] → Immediate Response
            ↓ No
        CellController → Route to Cell
            ↓
        Cell Response → Arbiter (if conflict)
            ↓
        Final Decision → Action/Sandbox/Deny
```
