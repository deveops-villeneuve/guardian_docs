---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_5ee806_15_Knowledge_12_PLATFORM_IDENTITY"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_12_PLATFORM_IDENTITY.md"
migration_date: "2026-01-31"
---

# 15 Knowledge 12 Platform Identity

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/15_Knowledge_12_PLATFORM_IDENTITY.md`*

---

# LLM Notebook: Platform Identity (Phase 6)

## Context
This notebook provides context for implementing the Platform Identity and Feature Flag system for Guardian Agent Enterprise. It covers the Authentication, Entitlements, and Sandbox architecture.

## Reference Documents
*   **Design**: `docs/design/11_PLATFORM_IDENTITY.md`
*   **Code Standards**: `docs/standards/GOLANG_CODING_STANDARDS.md`
*   **Project Structure**: `docs/PROJECT_STRUCTURE.md`

## Key Implementation Details

### 1. Authentication Schema
The CLI authenticates users via tokens stored locally.
*   **Config Path**: `~/.guardian/config/hosts.yml` (Linux/Mac)
*   **Structure**:
    ```yaml
    hosts:
      api.guardian.ai:
        user: "villeneuve"
        oauth_token: "ghp_..."
        tier: "pro"
    ```

### 2. Feature Gating Logic
Before executing any scanner, check entitlements.

**Python Logic (Conceptual)**:
```python
def check_entitlement(feature: str):
    user_config = load_config()
    if feature not in user_config.entitlements:
        if user_config.tier == 'demo':
            enable_sandbox_mode()
            return
        raise PermissionError(f"Upgrade to access {feature}")
```

**Go Logic (Conceptual)**:
```go
func (c *Config) IsFeatureEnabled(feature string) bool {
    // Check local cached claims or fetch from API
    return slices.Contains(c.Entitlements, feature)
}
```

### 3. Sandbox Mode
Sandbox mode simulates cloud responses without network calls to AWS/Azure.
*   **Trigger**: User Tier = `demo` OR `--sandbox` flag.
*   **Behavior**:
    *   `s3-list-buckets` returns fake buckets.
    *   `iam-check` returns safe, predetermined findings.
    *   **Goal**: Allow users to feel the UX without risk or credentials.

## Implemented Components (Phase 6)

### 1. Backend Identity Service
*   **Models**: `src/guardian_agent/core/identity/models.py` (UserTier, Entitlements)
*   **Service**: `src/api/services/auth_service.py` (Mock DB, Logic)
*   **JWT**: `src/api/services/jwt_handler.py` (HS256 Token Generation)
*   **Router**: `src/api/routes/auth.py` (`POST /login`, `GET /features`)

### 2. CLI Implementation (Go)
*   **Command**: `guardian-cli auth login` (Interactive Flow)
*   **Code**: `guardian_cli_go/cmd/guardian-cli/commands/auth.go`
*   **Dispatcher**: `guardian_cli_go/cmd/guardian-cli/main.go` (Auth case)

### 3. Usage
```bash
# 1. Login
guardian-cli auth login

# 2. Check Config
cat ~/.guardian/config/hosts.yml
```

## Implemented Components (Phase 9: Admin Sovereignty)

### 1. Admin Provisioning
*   **Router**: `src/api/routes/admin.py` (`POST /v1/admin/users`)
*   **Logic**: Enables creating users with specific Tiers (`demo`, `pro`, `enterprise`).
*   **Security**: Requires Admin/Architect privileges (currently bootstrapped).

### 2. CLI Tooling (Go)
*   **Command**: `guardian-cli admin create-user --email <email> --tier <tier>`
*   **Code**: `guardian_cli_go/cmd/guardian-cli/commands/admin.go`
*   **Integrations**: Connects to the Admin API to register users and prepare mTLS entitlements.
