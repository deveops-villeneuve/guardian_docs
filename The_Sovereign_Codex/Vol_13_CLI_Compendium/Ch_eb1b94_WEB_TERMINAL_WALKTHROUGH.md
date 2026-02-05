---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_eb1b94_WEB_TERMINAL_WALKTHROUGH"
original_path: "Project_Documentations/18_Guardian_CLI/WEB_TERMINAL_WALKTHROUGH.md"
migration_date: "2026-01-31"
---

# Web Terminal Walkthrough

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/WEB_TERMINAL_WALKTHROUGH.md`*

---

# Guardian Web Terminal & Authentication Walkthrough

## Overview

This milestone focused on stabilizing the **Sovereign Web Terminal** and implementing secure **Google OAuth 2.0 Identity Access Management (IAM)**. The terminal now provides a robust, Matrix-themed interface with auto-reconnection, database health monitoring, and strict email-based access control.

## 1. Web Terminal Features

### Robust Connectivity (`GuardianUplink`)

- **Auto-Reconnect:** Exponential backoff strategy ensures the terminal recovers connectivity after server restarts or network drops.
- **Bi-Directional Resize:** The frontend now sends `RESIZE:cols,rows` events to the backend, which updates the Linux PTY size via `fcntl.ioctl`. This eliminates layout breakage and "CPR" warnings.
- **Zombie Cleanup:** The backend aggressively monitors and kills subprocesses (`process.terminate()` -> `process.kill()`) when the WebSocket disconnects.

### UI/UX Enhancements

- **Status Indicators:**
  - `ONLINE` / `DB: ONLINE`: Green blinking indicator.
  - `WAITING CONNECTION`: Red blinking indicator (rapid flash) when WebSocket or DB is down.
- **Matrix Theme:** Consistent "Isis Gold / Matrix Green" color palette across the terminal and login page.
- **Cache Busting:** Added `?v=2` to script tags to ensure frontend updates propagate immediately.

## 2. Security: Google OAuth 2.0

We implemented a secure authentication layer using `authlib` and `Starlette SessionMiddleware`.

### Authentication Flow

1. **Unauthenticated Access:** User is redirected to `/login/google`.
2. **Login Page:** A Matrix-styled landing page prompts for Google Authentication.
3. **OAuth Callback:** The backend receives the token and retrieves user info.

### Authorization Whitelist

Strict access control is enforced. Even valid Google accounts are rejected unless they match the allowlist.

```python
# src/web/backend/terminal_server.py
allowed_user = os.getenv("GUARDIAN_ALLOWED_EMAIL", "lineuve@gmail.com")
if email != allowed_user:
    return RedirectResponse(url='/?error=unauthorized_email')
```

## 3. Configuration

To enable Authentication, the following environment variables must be set:

```bash
export GOOGLE_CLIENT_ID="<your-client-id>"
export GOOGLE_CLIENT_SECRET="<your-client-secret>"
export GUARDIAN_AUTH_REQUIRED="true"
export GUARDIAN_ALLOWED_EMAIL="lineuve@gmail.com"
```

*See `google_oauth_setup.md` for instructions on generating these credentials.*

## 4. Verification

- [x] **Terminal Resize:** Verified `vi` and `top` render correctly without artifacts.
- [x] **Offline Handling:** Verified "WAITING CONNECTION" appears immediately upon server stop.
- [x] **Access Control:** Verified valid email enters, invalid email is rejected.
