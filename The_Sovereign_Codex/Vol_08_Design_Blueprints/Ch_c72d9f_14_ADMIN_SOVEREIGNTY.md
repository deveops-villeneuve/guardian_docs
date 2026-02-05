---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_c72d9f_14_ADMIN_SOVEREIGNTY"
original_path: "Project_Documentations/05_Design/14_ADMIN_SOVEREIGNTY.md"
migration_date: "2026-01-31"
---

# 14 Admin Sovereignty

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/14_ADMIN_SOVEREIGNTY.md`*

---

# Design 14: Administrative Sovereignty (The Crown)

## 1. Context
With the completion of **Phase 7 (gRPC/mTLS)** and **Phase 8 (The Oracle)**, the Guardian Agent Enterprise platform required a centralized governance mechanism. Phase 9 establishes the **Administrative Sovereignty**, allowing the "Architect" to provision users, define entitlements (Tiers), and oversee the ecosystem securely.

## 2. Architecture

### 2.1. The Admin Endpoint (`/v1/admin`)
A dedicated API namespace separated from the standard user flows.
- **Path**: `src/api/routes/admin.py`
- **Security**: Protected by `require_admin_role` dependency.
- **Functionality**:
    - **User Creation**: Validates email uniqueness and registers the identity.
    - **Tier Assignment**: Maps Tiers (`demo`, `pro`, `enterprise`) to specific Feature Flags (e.g., `oracle_view`, `mtls_enabled`).
    - **mTLS Preparation**: For Enterprise users, pre-approves CSR signing requests.

### 2.2. The Admin CLI (`guardian-cli admin`)
The sword of the Architect. Integrated into the high-performance Go CLI.
- **Command Structure**: `guardian-cli admin [action] [flags]`
- **Sub-commands**:
    - `create-user`: Provisions a new identity.
    - *Planned*: `revoke`, `audit`, `cost-report`.

### 2.3. Identity Bootstrapping
To initialize the system, a "Bootstrap Mode" allows the first user (The Architect) to be created without prior authentication, establishing the root of trust.

## 3. Implementation Details

### Go CLI (`admin.go`)
Uses `cobra` for command structure and standard `net/http` for API communication. It's designed to be stateless, relying on the admin's local credentials (JWT/mTLS) for authorization.

### Backend Logic
*   **Database**: Mock/MongoDB (via `db.users`).
*   **Entitlements**: Dynamic mapping based on User Tier.
    *   **Demo**: Restricted to Sandbox.
    *   **Pro**: Basic Matrix access.
    *   **Enterprise**: Full access + Cost Oracle + mTLS.

## 4. Verification
The "Rito de Provisionamento" verified the flow:
1.  **Bootstrap**: Architect (`lineuve@gmail.com`) created via CLI.
2.  **Validation**: Backend confirmed creation and entitlement assignment.
3.  **Result**: System ready for multi-user operations.
