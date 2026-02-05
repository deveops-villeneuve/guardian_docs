---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_45a573_25_VERTEX_ORACLE_IMPLEMENTATION"
original_path: "Project_Documentations/00_ROOT/25_VERTEX_ORACLE_IMPLEMENTATION.md"
migration_date: "2026-01-31"
---

# 25 Vertex Oracle Implementation

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/00_ROOT/25_VERTEX_ORACLE_IMPLEMENTATION.md`*

---

# 🧠 Vertex Oracle Implementation Plan

**Version:** 1.0  
**Date:** 2026-01-26  
**Status:** Ready for Implementation  

---

## 1. Executive Summary

### Viability Assessment: ✅ **HIGHLY VIABLE**

| Criteria | Score | Rationale |
|----------|-------|-----------|
| **Architecture Fit** | 9/10 | Oracle routes already exist, Thoth module ready |
| **ROI** | 8/10 | Reduces alert fatigue 97%, enables multicloud correlation |
| **Complexity** | 7/10 | Single new module, clean integration points |
| **Risk** | Low | Graceful degradation if Vertex unavailable |

---

## 2. Architecture Integration

### Current State

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    ISIS     │     │    AMON     │     │    THOTH    │
│    (AWS)    │     │   (Azure)   │     │    (GCP)    │
└──────┬──────┘     └──────┬──────┘     └──────┬──────┘
       │                   │                   │
       └───────────────────┴───────────────────┘
                           │
                    ┌──────┴──────┐
                    │ Horus Proto │  ← Normalized findings
                    └──────┬──────┘
                           │
                    ┌──────┴──────┐
                    │   Oracle    │  ← Mock C++ engine
                    │   (Mock)    │
                    └─────────────┘
```

### Target State (with Vertex)

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    ISIS     │     │    AMON     │     │    THOTH    │
│    (AWS)    │     │   (Azure)   │     │    (GCP)    │
└──────┬──────┘     └──────┬──────┘     └──────┬──────┘
       │                   │                   │
       └───────────────────┴───────────────────┘
                           │
                    ┌──────┴──────┐
                    │ Horus Proto │
                    └──────┬──────┘
                           │
                    ┌──────┴──────┐
                    │   Oracle    │  ← Routes/MCP
                    └──────┬──────┘
                           │
              ┌────────────┴────────────┐
              │      Vertex Oracle      │  ← NEW: Gemini 1.5 Pro
              │   (Córtex Superior)     │
              └─────────────────────────┘
```

---

## 3. Files to Create/Modify

### New Files

| File | Purpose | Lines |
|------|---------|-------|
| `src/guardian_agent/ai_agent/models/vertex_oracle.py` | Core Vertex AI integration | ~120 |
| `src/guardian_agent/ai_agent/models/oracle_prompts.py` | Prompt templates | ~80 |
| `tests/unit/.../test_vertex_oracle.py` | Unit tests with mocks | ~100 |

### Files to Modify

| File | Change |
|------|--------|
| `pyproject.toml` | Add `google-cloud-aiplatform` dependency |
| `src/api/core/config.py` | Add `GCP_PROJECT_ID` setting |
| `src/api/routes/oracle.py` | Replace mock with Vertex calls |
| `src/api/services/findings_service.py` | Add AI augmentation for CRITICAL findings |

---

## 4. Configuration Required

### Environment Variables

```bash
GCP_PROJECT_ID=thoth-mirror-world
GCP_LOCATION=us-central1
VERTEX_MODEL_ID=gemini-1.5-pro-preview-0409
VERTEX_ENABLED=true
```

### GCP Setup

```bash
# Enable Vertex AI API
gcloud services enable aiplatform.googleapis.com

# Grant service account permissions
gcloud projects add-iam-policy-binding ${PROJECT_ID} \
  --member="serviceAccount:guardian-agent@${PROJECT_ID}.iam.gserviceaccount.com" \
  --role="roles/aiplatform.user"
```

---

## 5. Implementation Phases

### Phase 1: Core Module (Day 1)

- [x] Create `vertex_oracle.py` with Gemini integration
- [x] Create `oracle_prompts.py` for prompt management
- [x] Create unit tests with mocking

### Phase 2: API Integration (Day 2)

- [ ] Update `oracle.py` routes to use Vertex
- [ ] Add error handling and fallback to mock
- [ ] Implement caching for repeated queries

### Phase 3: Findings Augmentation (Day 3)

- [ ] Connect to `findings_service.py`
- [ ] Add "AI Opinion" field to finding responses
- [ ] Implement confidence threshold (>0.9)

### Phase 4: Telegram Integration (Day 4)

- [ ] Pre-filter alerts through Vertex
- [ ] Aggregate related findings into single insight
- [ ] Add "Explained by AI" section to messages

---

## 6. Cost Estimation

| Usage Scenario | Tokens/Day | Cost/Day |
|----------------|------------|----------|
| 50 CRITICAL findings | ~100K | ~$0.50 |
| 500 findings (all) | ~1M | ~$5.00 |
| Query Oracle (manual) | ~50K | ~$0.25 |

**Monthly estimate:** $150-$200 (assuming moderate usage)

---

## 7. Fallback Strategy

If Vertex AI is unavailable:

1. Log warning to monitoring
2. Return `{"error": "Vertex unavailable", "confidence": 0.0}`
3. Continue with rule-based analysis (CIS/GDPR)
4. Mark finding as "Pending AI Review"

---

## 8. Success Metrics

| Metric | Current | Target |
|--------|---------|--------|
| Alert volume | ~500/day | ~15 insights/day |
| False positive rate | Unknown | <5% |
| MTTR (critical) | 4 hours | 15 minutes |
| Multicloud correlation | Manual | Automatic |

---

*Ready for implementation. Proceed with Phase 1.*
