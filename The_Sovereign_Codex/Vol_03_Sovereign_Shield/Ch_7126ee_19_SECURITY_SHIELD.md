---
codex: Guardian Agent Enterprise
volume: "Vol_03_Sovereign_Shield"
volume_title: "O Escudo Soberano"
chapter_id: "Ch_7126ee_19_SECURITY_SHIELD"
original_path: "Project_Documentations/05_Design/19_SECURITY_SHIELD.md"
migration_date: "2026-01-31"
---

# 19 Security Shield

> *From 📘 O Escudo Soberano | Source: `Project_Documentations/05_Design/19_SECURITY_SHIELD.md`*

---

# 19 - Security Shielding (Isis)

> **Status**: Implementation (Phase 12) | **Component**: `guardian-cli`

## 1. Philosophy

The CLI is a sovereign entity operating in potentially hostile environments (client hardware). It must protect itself, its secrets, and its identity.

## 2. The Four Pillars of Defense

### A. Resilience (The Grace Period)

* **Problem**: Network flakiness should not cause Denial of Service.
* **Solution**: Identify "Survival Mode".
  * **Grace Period**: 15 minutes of offline operation.
  * **State Machine**: `ONLINE` -> `SURVIVAL` -> `BLOCKED`.
  * **UX**: Warn user, do not crash.

### B. Panic Kill (Remote Destruct)

* **Problem**: Hardware theft or compromise.
* **Solution**: Atomic self-destruction triggered by Master.
  * **Trigger**: Matrix Bus (`guardian:panic:<dna>`).
  * **Action**: Secure Wipe (0x00) of `hosts.yml` and self-termination.
  * **Security**: Wipes RAM keys before exit.

### C. Anti-Tamper (Integrity)

* **Problem**: Reverse engineering or patching.
* **Solution**: Pre-flight self-check.
  * **Anti-Debug**: Detect ptrace/debug flags.
  * **Self-Hash**: Compare running binary SHA256 with signed manifest.

### D. Memory Obfuscation (The Veil)

* **Problem**: Strings like AWS Keys sitting in RAM dumps.
* **Solution**: XOR Obfuscation at rest in RAM.
  * **Implementation**: `SecureString` struct.
  * **Behavior**: Data is encrypted in memory. Decrypted only for the microseconds of HTTP transport. Wiped immediately after.

## 3. Implementation Plan

* **Package**: `src/guardian_cli_go/internal/security`
* **Modules**:
  * `resilience.go`
  * `panic.go`
  * `antitamper.go`
  * `memory.go` (Obfuscation)

## 4. Integration

Main loop of `guardian-cli` checks:

1. `antitamper.RunSecurityCheck()` (Startup)
2. `resilience.Check()` (Before Scan)
3. `panic.Listen()` (Background Goroutine)
4. `memory.NewSecureString()` (Config Load)
