---
codex: Guardian Agent Enterprise
volume: "Vol_15_Knowledge_Vault"
volume_title: "Cofre do Conhecimento"
chapter_id: "Ch_019d3c_15_Knowledge_01_PROJECT_OVERVIEW"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_01_PROJECT_OVERVIEW.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 01 Project Overview

> *From 🔐 Cofre do Conhecimento | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_01_PROJECT_OVERVIEW.md`*

---

# 01 - Project Overview

> Guardian Agent Enterprise v3.7.0 | Release 07 | January 2026

## What Is This Project?

Guardian Agent is an **enterprise-grade AWS security scanner** that:

1. **Scans AWS Resources** - Discovers and analyzes 382+ AWS services (100% boto3 coverage).
2. **Detects Security Issues** - Misconfigurations, vulnerabilities, exposures with **Active Defense**.
3. **Orchestrates Remediation** - **NEW**: Rule 0 Protocol (Approval Workflow) & "Healing" Decrees.
4. **Calculates Compliance** - CIS, GDPR, HIPAA, PCI-DSS, LGPD, SOC 2, ISO 27001.
5. **Provides AI Analysis** - **NEW**: MCP Server for LLM Agent integration (Claude/Windsurf).

## Key Components (Release 07)

| Component | Location | Purpose |
|-----------|----------|---------|
| **K3s / Podman** | `192.168.1.83` | Production Infrastructure |
| **Scanners** | `src/guardian_agent/scanner/` | AWS resource scanning (Full Coverage) |
| **API Gateway** | `src/api/` | FastAPI REST endpoints (v3.7.0) |
| **MCP Server** | `src/mcp/` | **NEW**: Model Context Protocol for Agents |
| **Panopticon UI**| `src/guardian-panopticon/` | **NEW**: Next.js 16 Web Dashboard |
| **Active Defense**| `src/guardian_agent/remediation/` | **NEW**: Rule 0 Protocol & Enforcement |
| **ISIS Mirror** | `src/guardian_agent/isis/` | **NEW**: Hybrid Simulation (LocalStack) |
| **Identify** | `src/guardian_cli_go` | V2 CLI (Go) with TUI |

## Current Scale

```text
Source Files:    950+
Unit Tests:      1,400+ (Covering Remediation & MCP)
Test Coverage:   High (ISIS Target Met)
Scanner Files:   719 (Refactored)
AWS Services:    382+ (100% Coverage)
Decrees:         8,926 (Policy as Code)
```

## Technology Stack

- **Language**: Python 3.11+ (API/SDK), Go 1.21+ (CLI), TypeScript (UI)
- **Framework**: FastAPI, Celery, Next.js 16, MCP Protocol
- **Infrastructure**: Podman (Primary), K3s (Hybrid)
- **Database**: MongoDB (State/Decrees), Redis (Queue/Cache)
- **Cloud**: AWS (boto3), ISIS (Hybrid: Mock + LocalStack)

## Main Entry Points

```bash
# Deploy to K3s (Release 05)
guardian deploy --enable-finops

# Run Telegram Bot (Local)
go run src/bot/feature_flags.go
```

## Compliance Frameworks Supported

- CIS AWS Foundations Benchmark (20+ controls)
- GDPR (EU data protection)
- HIPAA (US healthcare)
- PCI-DSS (payment card)
- LGPD (Brazil data protection)
- SOC 2 (service organization)
- ISO 27001 (information security)
- OWASP (application security)

## Security Detection Capabilities

| Category | Examples |
|----------|----------|
| **IAM** | Root MFA, access key rotation, password policies |
| **S3** | Public buckets, encryption, logging |
| **RDS** | Public access, encryption, backups |
| **EC2** | Security groups, EBS encryption, IMDSv2 |
| **Lambda** | Runtime EOL, public functions, secrets in env |
| **Network** | VPC flow logs, security groups, NACLs |
