---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_7350e1_CI_CD_DOCUMENTATION"
original_path: "Project_Documentations/08_Technical/CI_CD_DOCUMENTATION.md"
migration_date: "2026-01-31"
---

# Ci Cd Documentation

> *From 📖 Grimório Técnico | Source: `Project_Documentations/08_Technical/CI_CD_DOCUMENTATION.md`*

---

# Guardian Agent - CI/CD Documentation

## Overview

The Guardian Agent project uses a hybrid CI/CD approach:
- **GitHub Actions**: Lightweight code quality checks (linting, formatting)
- **Jenkins**: Heavy-duty testing and integration pipelines

## GitHub Actions Workflows

### Code Quality Workflow (`.github/workflows/lint.yml`)

Runs on every PR and push to `main`/`develop` branches.

#### Jobs

1. **Lint with Flake8**
   - Checks Python syntax errors and undefined names
   - Enforces max line length of 120 characters
   - Max complexity: 10
   - Ignores: E203, W503

2. **Format Check (Black)**
   - Verifies code formatting (non-blocking)
   - Line length: 120 characters

3. **Import Sorting (isort)**
   - Checks import organization (non-blocking)
   - Profile: black-compatible

#### Configuration

```yaml
# Flake8 critical checks (blocking)
flake8 src/ tests/ --select=E9,F63,F7,F82

# Flake8 style checks (non-blocking)
flake8 src/ tests/ --max-line-length=120 --ignore=E203,W503
```

## Pre-commit Hooks

### Installation

```bash
# Link the pre-commit hook
ln -s ../../scripts/pre-commit.sh .git/hooks/pre-commit

# Or install globally
cp scripts/pre-commit.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

### What it checks

- Python syntax errors (E9, F63, F7, F82)
- Only on staged `.py` files
- Blocks commit if critical issues found

### Skip hook (when needed)

```bash
git commit --no-verify -m "message"
```

## Jenkins Pipelines

Jenkins remains the "Heavy Lifter" for comprehensive testing:

### Available Jobs

1. **API Tests** - FastAPI endpoint testing
2. **Scanner Tests** - AWS scanner validation
3. **Core Tests** - Core functionality
4. **AI Tests** - ML model testing
5. **Analyzer Tests** - Resource analyzer
6. **MCP Tests** - Model Context Protocol
7. **All Units** - Complete test suite

### Jenkins Configuration

See [jenkins_documentation.md](jenkins_documentation.md) for detailed pipeline information.

## Code Quality Standards

### Python Style Guide

- **Line Length**: 120 characters
- **Complexity**: Max 10 (McCabe)
- **Imports**: Sorted with isort (black profile)
- **Formatting**: Black-compatible

### Ignored Rules

- `E203`: Whitespace before ':' (Black compatibility)
- `W503`: Line break before binary operator (PEP 8 update)

## Workflow

### For Contributors

1. **Local Development**
   ```bash
   # Install pre-commit hook
   ln -s ../../scripts/pre-commit.sh .git/hooks/pre-commit

   # Install dev dependencies
   pip install -r requirements-dev.txt

   # Run checks manually
   flake8 src/ tests/
   black --check src/ tests/
   isort --check-only src/ tests/
   ```

2. **Before Committing**
   - Pre-commit hook runs automatically
   - Fix any critical issues flagged

3. **Creating PR**
   - GitHub Actions runs automatically
   - Must pass linting checks
   - Jenkins tests run on merge

### For Reviewers

1. Check GitHub Actions status (must be green)
2. Review code changes
3. Approve and merge
4. Jenkins runs full test suite on main

## Troubleshooting

### Flake8 Errors

```bash
# Check specific file
flake8 path/to/file.py

# Auto-fix some issues
autopep8 --in-place --aggressive path/to/file.py
```

### Black Formatting

```bash
# Format code
black src/ tests/

# Check without modifying
black --check src/ tests/
```

### Import Sorting

```bash
# Sort imports
isort src/ tests/

# Check only
isort --check-only src/ tests/
```

## Future Enhancements

### Phase 2.5 (Planned)
- Add type checking with mypy
- Security scanning with bandit
- Dependency vulnerability checks
- Coverage reporting in PRs

### Phase 3 (Future)
- Automated deployment pipelines
- Performance benchmarking
- Integration test automation

---

*Last Updated: 2025-12-20*
*Status: Phase 2.4 Complete ✅*
