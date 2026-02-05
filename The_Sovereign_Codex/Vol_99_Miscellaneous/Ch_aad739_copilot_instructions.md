---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_aad739_copilot_instructions"
original_path: ".github/copilot-instructions.md"
migration_date: "2026-01-31"
---

# Copilot-Instructions

> *From 📁 Miscellaneous | Source: `.github/copilot-instructions.md`*

---

# Guardian Agent Enterprise - AI Instructions

You are working on the Guardian Agent Enterprise project, a Python-based AWS security scanner.

## 🎯 CRITICAL FIRST STEP

Before writing ANY code, you MUST read and follow:
- `docs/PYTHON_CODING_STANDARDS.md` (MANDATORY)
- `docs/SCANNER_ARCHITECTURE.md`

## Core Principles

1. **Follow PEP 8** strictly (see PYTHON_CODING_STANDARDS.md)
2. **Use Composite Design Pattern** for all scanners
3. **Preserve intelligence features** (security analysis, compliance scoring)
4. **Maintain backward compatibility** (zero breaking changes)
5. **Keep code modular** (functions <50 lines, classes <500 lines, files <1000 lines)

## Scanner Architecture

All scanners follow this structure:
```
scanner/{category}/{service}/
├── main.py              # Composite
├── base_sub_scanner.py  # Base class
└── {component}.py       # Sub-scanners
```

## Code Standards

- **Naming**: snake_case (functions), PascalCase (classes), ALL_CAPS (constants)
- **Type Hints**: Required on all functions
- **Docstrings**: Required on all classes and methods
- **Logging**: Structured with emojis (🔴, ⚠️, ✅)
- **Testing**: Unit tests for all new code

## Reference Examples

- EC2 Scanner: `src/guardian_agent/scanner/compute/ec2/`
- Security Hub: `src/guardian_agent/scanner/security/securityhub/`

For complete guidelines, see `docs/PYTHON_CODING_STANDARDS.md`.
