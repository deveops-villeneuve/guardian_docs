---
codex: Guardian Agent Enterprise
volume: "Vol_07_Report_Chronicles"
volume_title: "Crônicas de Relatórios"
chapter_id: "Ch_3b1813_doc_cycle"
original_path: ".agent/workflows/doc-cycle.md"
migration_date: "2026-01-31"
---

# Doc-Cycle

> *From 📊 Crônicas de Relatórios | Source: `.agent/workflows/doc-cycle.md`*

---

# Documentation Cycle Workflow

Workflow para manter a documentação sincronizada através de ciclos automáticos.

## Quick Commands

// turbo

### 1. Run Full Cycle

```bash
python utils/00_docs/run_cycle.py
```

// turbo

### 2. Analyze Changes Only

```bash
python utils/00_docs/run_cycle.py --analyze
```

// turbo

### 3. Dry Run (Simulation)

```bash
python utils/00_docs/run_cycle.py --dry-run
```

// turbo

### 4. Check Cycle Status

```bash
cat utils/00_docs/cycle_state.json
```

## Individual Scripts

// turbo

### Analyze

```bash
python utils/00_docs/13_cycle_analyze.py
```

// turbo

### Plan

```bash
python utils/00_docs/14_cycle_plan.py
```

// turbo

### Execute

```bash
python utils/00_docs/15_cycle_execute.py
```

// turbo

### Report

```bash
python utils/00_docs/16_cycle_report.py
```

## After Cycle

1. Review cycle report: `cat Project_Documentations/06_Cycles/CYCLE_HISTORY.md`
2. Check individual report: `ls utils/00_docs/cycle_reports/`
3. Commit changes if satisfied: `git add -A && git commit -m "docs: cycle update"`

## Troubleshooting

### Resume Interrupted Cycle

```bash
python utils/00_docs/run_cycle.py --resume
```

### Generate Report Only

```bash
python utils/00_docs/run_cycle.py --report-only
```

### View Analysis Result

```bash
cat utils/00_docs/analysis_result.json | python -m json.tool
```

### View Execution Plan

```bash
cat utils/00_docs/cycle_plan.json | python -m json.tool
```
