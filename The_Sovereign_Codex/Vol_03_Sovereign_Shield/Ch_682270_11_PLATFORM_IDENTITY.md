---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_682270_11_PLATFORM_IDENTITY"
original_path: "Project_Documentations/05_Design/11_PLATFORM_IDENTITY.md"
migration_date: "2026-01-31"
---

# 11 Platform Identity

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/05_Design/11_PLATFORM_IDENTITY.md`*

---

# Platform Identity & Entitlements Architecture (Phase 6)

> **STATUS**: ✅ Implemented (v3.6.0) | **Reference**: `docs/LLM_Notebooks/12_PLATFORM_IDENTITY.md`

## 1. Overview
This document outlines the architecture for transforming the Guardian Agent CLI into a SaaS-ready platform with centralized identity, authentication, and feature management. The goal is to support "Email + Token" login, similar to `gh` CLI, and enable dynamic feature flags based on user tiers (Demo vs. Pro).

## 2. Core Concepts

### 2.1 Identity Model
*   **User**: Identified by Email.
*   **Tier**: `demo` (Sandbox only), `pro` (Real Cloud Access), `enterprise` (SAML/SSO).
*   **Credentials**:
    *   **CLI Token**: A long-lived JWT or PAT (Personal Access Token) generated via API.
    *   **Device Flow**: `guardian-cli auth login` initiates a browser flow or device code flow.

### 2.2 Feature Flags (Entitlements)
Features are gated at runtime based on the authenticated user's tier.
*   **Mechanism**: JWT Claims or API Profile endpoint (`GET /user/entitlements`).
*   **Enforcement**: Middleware in Go/Python CLIs.
*   **Sandbox Mode**: Users without `cloud_access` entitlement are forced into Sandbox Mode (simulated scans).

## 3. Architecture Components

### 3.1 Backend (Guardian Platform API)
*   **Service**: New `auth-service` or module in API Gateway.
*   **Database**: Users, Teams, Tokens (e.g., PostgreSQL).
*   **Endpoints**:
    *   `POST /auth/login`: Exchange credentials for Token.
    *   `POST /auth/device/code`: Device flow initiation.
    *   `GET /user/profile`: Returns entitlements and feature flags.

### 3.2 CLI Client (Go/Python)
*   **Command**: `guardian-cli auth login`.
*   **Storage**: Securely store token in `~/.guardian/config/hosts.yml` (similar to GitHub CLI).
*   **Middleware**:
    ```go
    func AuthMiddleware(next Command) Command {
        return func(ctx Context) {
            token := loadToken()
            features := fetchFeatures(token)
            if !features.Enabled(next.Name()) {
                print("Upgrade plan to access this feature.")
                return
            }
            next(ctx)
        }
    }
    ```

## 4. Workflows

### 4.1 Login Flow
1. User runs `guardian-cli auth login`.
2. CLI generates one-time code and opens browser to `https://platform.guardian.ai/activate`.
3. User logs in (Email/Password or SSO) and confirms code.
4. API issues JWT to CLI.
5. CLI saves JWT to local config.

### 4.2 Execution Flow (Scan)
1. User runs `guardian-cli scan --account ...`.
2. CLI checks local JWT validation.
3. If Tier = `demo`:
   *   Force `sandbox=true`.
   *   Execute mock scanners.
   *   Print "Running in Sandbox Mode".
4. If Tier = `pro`:
   *   Allow real AWS calls.
   *   Execute real scanners (AWS SDK).

## 5. Security Considerations
*   **Token Storage**: Use OS Keyring where possible, fallback to chmod 600 file.
*   **Scope**: Tokens should have specific scopes (e.g., `scan:read`, `scan:execute`).
*   **Revocation**: API must support token revocation.
