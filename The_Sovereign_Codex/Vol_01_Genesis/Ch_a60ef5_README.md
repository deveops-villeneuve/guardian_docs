---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_a60ef5_README"
original_path: "Project_Documentations/02_01_Zero_Day_Genesis/Precompiled_Data/Decrees/01_security_identity/sso/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/02_01_Zero_Day_Genesis/Precompiled_Data/Decrees/01_security_identity/sso/README.md`*

---

# SSO - AWS IAM Identity Center

> **Domain**: Security & Identity (01)
> **Service**: AWS IAM Identity Center (formerly AWS SSO)

---

## Overview

AWS IAM Identity Center permite gerenciamento centralizado de acesso a múltiplas contas AWS e aplicações empresariais.

## Decree Considerations

| Aspect | Policy |
|--------|--------|
| MFA Enforcement | Mandatory for all users |
| Session Duration | 8 hours maximum |
| Permission Sets | Least privilege principle |
| External IdP | Okta/Azure AD integration |

## Operations Pending

This directory will be populated with:

- SSO permission set decrees
- Session policy decrees
- MFA enforcement decrees
- IdP integration decrees

## Related AWS Services

- IAM Identity Center
- AWS Organizations
- IAM Roles
- AWS Control Tower

---

*Part of Guardian Agent Decree Schema - Security & Identity*
