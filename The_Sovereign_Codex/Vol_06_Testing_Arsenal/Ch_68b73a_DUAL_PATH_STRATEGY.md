---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_68b73a_DUAL_PATH_STRATEGY"
original_path: "Project_Documentations/03_Testing/01_integration/DUAL_PATH_STRATEGY.md"
migration_date: "2026-01-31"
---

# Dual Path Strategy

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/01_integration/DUAL_PATH_STRATEGY.md`*

---

# 🛡️ The Dual-Path Validation Strategy: The Two Filters

> **Philosophy**: Quality is not a single state, but the result of passing through successive implementation filters. A system is only considered "Production Ready" (200% Assertiveness) when it survives both the Logical Filter (The Matrix) and the Environmental Filter (The Real World).

## 1. The Filter Architecture

We employ a strict **Dual-Path Architecture** where the *exact same code* is subjected to two radically different realities. This ensures that we can isolate **Logic Bugs** from **Environment Bugs**.

### 🧪 Filter 1: The Matrix (Mock Path)

* **Command**: `./run_tests_mock.sh`
* **Environment**: `GUARDIAN_TEST_MODE=mock`
* **The "Lie"**: The system *believes* it is talking to AWS/DBs, but it is talking to `moto`/`mongomock` in memory.
* **Objective**: **Validate Logic & Handling**.
  * Does the code handle a 404 correctly?
  * Does the data transformation pipeline work?
  * Are exceptions caught and wrapped properly?
* **What it Catches**: Syntax errors, Logic flaws, Transformation bugs, State management issues.
* **Blind Spot**: Network latency, Credentials, Firewall rules, Service limits, API version mismatches.

### 🌍 Filter 2: The Real World (Integration Path)

* **Command**: `./run_tests_real.sh`
* **Environment**: `GUARDIAN_TEST_MODE=real`
* **The "Truth"**: The system talks to real endpoints (AWS, Localhost API, Remote DB).
* **Objective**: **Validate Environment & Connectivity**.
  * Do we have the right IAM permissions?
  * Is the firewall blocking port 443?
  * Are we being throttled by AWS Quotas?
  * Is the database password correct?
* **What it Catches**: IAM/Auth errors, Network timeouts, DNS issues, Quota limits.
* **Pre-requisite**: Must pass Filter 1 first.

---

## 2. Technical Implementation

The magic happens in `tests/conftest.py`. We use **Dependency Injection & Interception** to switch realities transparently.

### The Mechanism

The test code **never changes**. It always calls `boto3.client('ec2')`.

```python
# The Code (Immutable)
def scan_ec2():
    client = boto3.client("ec2")
    return client.describe_instances()
```

### The Switch (`conftest.py`)

1. **Isolation (The Bodyguard)**:
    * We wrap `socket.connect` with `_guarded_connect`.
    * **In Mock Mode**: If any code tries to leave `localhost`, `ConnectionRefused` is raised immediately. "You shall not pass."
    * **In Real Mode**: The guard steps aside. Traffic flows properly.

2. **Simulation (The Hologram)**:
    * **In Mock Mode**: We inject `moto.mock_aws()` automatically. The `boto3` calls are intercepted in memory. The response is instantaneous and free.
    * **In Real Mode**: We do nothing. `boto3` behaves natively, connecting to `aws.amazon.com`.

---

## 3. Workflow for Developers

1. **Write Code**: Implement your scanner.
2. **Run Matrix (`./run_tests_mock.sh`)**:
    * *Fast Loop*. Fix logical bugs instantly.
    * **Success** = "My code is logically sound."
3. **Run Real (`./run_tests_real.sh`)**:
    * *Slow Loop*. Verify against real infra (or LocalStack).
    * **Success** = "My code works in the real world."
4. **Merge**: Only when **both** filters are green.

## 4. Coverage Status

| Component | Matrix (Mock) | Real World | Status |
| :--- | :---: | :---: | :--- |
| **EC2 Scanner** | ✅ Verified | ⚠️ Pending Creds | **Ready** |
| **S3 Scanner** | 🔄 Implementing | ⚠️ Pending Creds | **InProgress** |
| **IAM Scanner** | 🔄 Implementing | ⚠️ Pending Creds | **InProgress** |
| **API Gateway** | ✅ Verified | ✅ Verified (Local) | **Done** |
