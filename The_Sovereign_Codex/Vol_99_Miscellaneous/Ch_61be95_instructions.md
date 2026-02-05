---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_61be95_instructions"
original_path: ".ai/instructions.md"
migration_date: "2026-01-31"
---

# Instructions

> *From 📁 Miscellaneous | Source: `.ai/instructions.md`*

---

# AI Code Assistant Configuration

## Project: Guardian Agent Enterprise

### Primary Reference Documents

**MUST READ BEFORE CODING:**
1. `docs/PYTHON_CODING_STANDARDS.md` - Complete coding standards
2. `docs/SCANNER_ARCHITECTURE.md` - Architecture guide
3. `docs/SCANNER_REFACTORING_SUMMARY.md` - Refactoring patterns

### Quick Rules

- Follow PEP 8 strictly
- Use Composite Pattern for scanners
- Functions max 50 lines
- Classes max 500 lines
- Files max 1000 lines
- Always use type hints
- Always add docstrings
- Preserve intelligence features
- Maintain backward compatibility

### Architecture Pattern

```python
# Composite Scanner
class ServiceScanner(CompositeScanner):
    def _register_sub_scanners(self):
        self.register_scanner(Component1Scanner)
        self.register_scanner(Component2Scanner)

# Sub-Scanner
class Component1Scanner(BaseServiceSubScanner):
    def scan(self, regions: List[str]) -> Dict[str, Any]:
        # Implementation
        pass
```

See `docs/PYTHON_CODING_STANDARDS.md` for complete guidelines.
