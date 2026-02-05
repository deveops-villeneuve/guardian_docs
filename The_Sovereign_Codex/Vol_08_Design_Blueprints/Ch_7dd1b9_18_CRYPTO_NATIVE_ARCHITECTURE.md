---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_7dd1b9_18_CRYPTO_NATIVE_ARCHITECTURE"
original_path: "Project_Documentations/05_Design/18_CRYPTO_NATIVE_ARCHITECTURE.md"
migration_date: "2026-01-31"
---

# 18 Crypto Native Architecture

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/18_CRYPTO_NATIVE_ARCHITECTURE.md`*

---

# 18 - Crypto-Native Architecture (Isis)

> **Status**: Draft (Phase 11) | **Feature Flag**: `ENABLE_CRYPTO_PAYMENT`

## 1. The Vision

Transform the Guardian Agent into a generic, crypto-native system where payment confirmation is decentralized and sovereign. No intermediaries, just code listening to the heartbeat of the Blockchain.

## 2. Components

### A. The Watcher (Golang)

* **Lib**: `go-ethereum`
* **Role**: Connects to Polygon RPC, filters for `Transfer` events on the USDT Contract.
* **Logic**:
  * Listens to logs.
  * Extracts `To` address (Must match `MY_WALLET`).
  * Extracts `Value` (USDT 6 decimals).
  * **CRITICAL**: Waits for `CONFIRMATION_BLOCKS` (Default: 12).

### B. Payment Matching (Identifier Cents)

* **Concept**: Use the decimal precision of USDT as a Transaction ID.
* **Formula**: `FinalAmount = BasePrice + (Fingerprint / 1,000,000)`
* **Example**:
  * Base: $10.00
  * Fingerprint: `123`
  * Amount: `10.000123` USDT
* **Database**:
  * Collection: `pending_orders`
  * Index: `{ "fingerprint": 1, "status": "PENDING" }`
  * TTL: 24 hours.

### C. Conciliation Service (The Webhook)

* **Trigger**: Watcher confirms transaction.
* **Process**:
    1. **Find**: Search DB for `Amount` (microseconds precision).
    2. **Match**: Identify `HardwareDNA` associated with that fingerprint.
    3. **Activate**: Send `OdometerUnlock` command to Redis Matrix Bus.
    4. **Audit**: Log the transaction hash and details.
    5. **Notify**: Telegram Bot "💰 Payment Received: 10.000123 USDT".

## 3. Deployment Strategy

* **Feature Flagged**: controlled via `/feature crypto on/off`.
* **Infrastructure**: Runs as a lightweight Go routine in `api-gateway` or potentially a standalone sidecar `crypto-watcher`.

## 4. Audit Log Schema

```json
{
  "tx_hash": "0x123...",
  "block_number": 12345678,
  "hardware_dna": "7A2F...",
  "base_amount": 10.00,
  "fingerprint": 123,
  "token": "USDT",
  "network": "Polygon",
  "timestamp": "2025-12-30T10:00:00Z"
}
```

## 5. Security

* **Double Spend**: Mitigated by Block Depth check.
* **Fingerprint Collision**: Application logic ensures unique active fingerprints per time window.
