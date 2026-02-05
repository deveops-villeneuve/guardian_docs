---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_9317b5_13_OPTIMIZATION_GRPC"
original_path: "Project_Documentations/05_Design/13_OPTIMIZATION_GRPC.md"
migration_date: "2026-01-31"
---

# 13 Optimization Grpc

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/13_OPTIMIZATION_GRPC.md`*

---

# Phase 7: Optimization & gRPC Architecture

> **STATUS**: ✅ Implemented (v3.7.0) | **Reference**: `docs/PROJECT_STRUCTURE.md`

## 1. Overview
This phase introduces high-performance communication and execution layers to the Guardian Agent ecosystem. By moving from REST/JSON to gRPC/Protobuf and introducing concurrent execution in Go, we significantly reduce latency and increase throughput.

## 2. Core Components

### 2.1 The "Holy Verb" (Protobuf)
**Location**: `src/guardian_agent/ai_agent/proto/matrix.proto`
- Defines the binary contract between CLI and Matrix.
- **Service**: `MatrixEngine`
- **RPC**: `SimulateIntention(SimulateRequest) returns (SimulateResponse)`
- **Optimization**: Uses `bytes` for side-effect JSON to avoid double-serialization overhead.

### 2.2 The "Hearing Heart" (Python Server)
**Location**: `src/guardian_agent/ai_agent/matrix_grpc_server.py`
- **Framework**: `grpc.aio` (AsyncIO)
- **Port**: 50051
- **Role**: Receives intents, processes them via `MatrixService`, and returns binary verdicts directly to the CLI.

### 2.3 The "Wings of Go" (Concurrency)
**Location**: `guardian_cli_go/internal/engine/concurrent_scanner.go`
- **Pattern**: Fan-out / Fan-in using Goroutines and Channels.
- **Function**: `RegionalOrchestrator(regions []string)`
- **Behavior**: Spawns a lightweight thread per region, waits for all to complete (`sync.WaitGroup`), and aggregates results.

### 2.4 The "Fast Mind" (Redis Cache)
**Location**: `src/guardian_agent/core/identity/cache.py`
- **Storage**: Redis
- **Key**: `auth:{email}`
- **TTL**: 1 hour
- **Latency**: < 1ms for Entitlement checks.

## 3. Communication Flow

```mermaid
sequenceDiagram
    participant CLI as Go CLI (Wings)
    participant Redis as Identity Cache (Mind)
    participant gRPC as Python Matrix (Heart)

    CLI->>Redis: Check Entitlements (<1ms)
    alt Denied
        CLI-->>User: Access Denied
    else Approved
        CLI->>gRPC: SimulateIntention (Protobuf)
        gRPC-->>CLI: Verdict (Binary)
        CLI->>CLI: Render Visuals
    end
```

## 4. Benchmarks (Projected)
- **Serialization**: 10x faster than JSON.
- **Network Overhead**: 60% reduction in payload size.
- **Scan Time**: Linear reduction based on concurrency (20 regions ~ time of 1 region).

## 5. Next Steps
- Implement `TestFlight` script to measure real-world latency.
- expand `matrix.proto` to support full Scan results.
