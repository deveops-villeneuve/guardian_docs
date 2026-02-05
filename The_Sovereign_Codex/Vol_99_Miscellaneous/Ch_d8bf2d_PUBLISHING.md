---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_d8bf2d_PUBLISHING"
original_path: "libs/guardian-sdk-python/docs/PUBLISHING.md"
migration_date: "2026-01-31"
---

# Publishing

> *From 📁 Miscellaneous | Source: `libs/guardian-sdk-python/docs/PUBLISHING.md`*

---

# Guardian SDK Python - Publishing Guide

## Overview

This document describes how to set up CI/CD and publish the SDK to PyPI.

## Repository Setup

### 1. Create GitHub Repository

```bash
# Create the repository on GitHub
gh repo create guardian-security/guardian-sdk-python \
    --public \
    --description "Official Python SDK for Guardian Agent Enterprise" \
    --license Apache-2.0

# Clone and push content
git clone https://github.com/guardian-security/guardian-sdk-python.git
cp -r libs/guardian-sdk-python/* guardian-sdk-python/
cd guardian-sdk-python
git add .
git commit -m "feat: initial SDK release v0.1.0"
git tag v0.1.0
git push origin main --tags
```

### 2. PyPI Account Setup

1. Create account at <https://pypi.org/>
2. Enable 2FA
3. Create API token: Account Settings → API Tokens → Add Token
4. Name: `guardian-sdk-publish`
5. Scope: Project → `guardian-sdk`

### 3. Jenkins Configuration

#### Create Credentials

1. Go to Jenkins → Manage Jenkins → Credentials
2. Add credential:
   - Kind: Secret text
   - ID: `pypi-guardian-sdk`
   - Secret: (paste PyPI API token)

#### Create Pipeline Job

1. New Item → Pipeline
2. Name: `guardian-sdk-python`
3. Configure:
   - Pipeline from SCM
   - Git: `https://github.com/guardian-security/guardian-sdk-python.git`
   - Script path: `Jenkinsfile`
   - Branches: `*/main`, `*/develop`, `*/feature/*`

#### Webhook (Optional)

Configure GitHub webhook to trigger on push:

- URL: `https://jenkins.guardian-security.io/github-webhook/`
- Events: Push, Pull Request

## Manual Publishing

### Build

```bash
cd libs/guardian-sdk-python

# Install build tools
pip install build twine

# Build package
python -m build

# Check package
twine check dist/*
```

### Test PyPI (Recommended First)

```bash
# Upload to Test PyPI
twine upload --repository testpypi dist/*

# Test installation
pip install --index-url https://test.pypi.org/simple/ guardian-sdk
```

### Production PyPI

```bash
# Upload to PyPI
twine upload dist/*

# Verify installation
pip install guardian-sdk
```

## Versioning

We follow [Semantic Versioning](https://semver.org/):

- MAJOR: Breaking API changes
- MINOR: New features (backward compatible)
- PATCH: Bug fixes

### Release Process

1. Update version in `pyproject.toml`
2. Update `CHANGELOG.md`
3. Create git tag: `git tag v0.2.0`
4. Push: `git push origin main --tags`
5. Jenkins will automatically publish tagged releases

## Package Verification

After publishing:

```python
# Verify installation
from guardian_sdk import GuardianClient, __version__
print(f"guardian-sdk version: {__version__}")

# Quick test
client = GuardianClient(api_url="https://api.guardian-security.io")
print(client)
```

## Troubleshooting

### Build Errors

```bash
# Clean previous builds
rm -rf dist/ build/ *.egg-info

# Reinstall in development mode
pip install -e ".[dev]"
```

### Upload Errors

- **403 Forbidden**: Check API token permissions
- **400 Bad Request**: Version already exists (bump version)
- **500 Error**: Try again later

## Links

- PyPI: <https://pypi.org/project/guardian-sdk/>
- Docs: <https://docs.guardian-security.io/sdk/python>
- GitHub: <https://github.com/guardian-security/guardian-sdk-python>
