---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_103b6b_18_Guardian_CLI_Project_Context"
original_path: "Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/18_Guardian_CLI_Project_Context.md"
migration_date: "2026-01-31"
---

# 18 Guardian Cli Project Context

> *From 💻 Compêndio CLI | Source: `Project_Documentations/Manifest_Guardian_Agent_Enterprise/New_Manifest_2026/18_Guardian_CLI_Project_Context.md`*

---

# Guardian CLI - Project Context for NotebookLM

## Project Overview

Guardian CLI is a command-line tool written in Go for performing AWS security and compliance scans. It is part of the Guardian Agent Enterprise infrastructure.

## Key Features

* **Scanning:** Scans AWS accounts across 29 categories and 627+ scanners.
* **Compliance:** Checks against frameworks like CIS, SOC2, PCI-DSS, HIPAA.
* **Multicloud:** Architecture supports multicloud expansion (via `matrix.proto`).
* **Profiling:** Native Go profiling (cpu, mem, block, mutex) integration.
* **Cross-Platform:** Builds for Linux, macOS, and Windows.

## Recent Refactoring (v2.0.0)

The main entry point `cmd/guardian-cli/main.go` was recently refactored to reduce complexity and file size. It was split into several files within the `main` package:

1. **`main.go`**: Entry point, global flag parsing (`--profile`, `--pprof-port`), and command dispatching (`switch args[0]`).
2. **`scan_cmd.go`**: Handles `guardian-cli scan`. Contains logic for real AWS scans and Sandbox mode (`runSandboxScan`, `runRealScan`).
3. **`list_cmd.go`**: Handles `guardian-cli list` (categories, scanners, findings).
4. **`compliance_cmd.go`**: Handles `guardian-cli compliance` (check, score, frameworks).
5. **`report_cmd.go`**: Handles `guardian-cli report` (compliance, findings, summary).
6. **`profile.go`**: Sets up `pprof` (CPU, Memory, Block, Mutex profiling) and HTTP server.
7. **`misc_cmds.go`**: Handles `validate`, `describe`, `categories`, and `version`.
8. **`iam_cmd.go`**: Handles IAM primitives (`list-users`, `create-role`, etc.).
9. **`s3_cmd.go`**: Handles S3 Data Sovereignty (`create-secure`, `remediate-public`).
10. **`ec2_cmd.go`**: Handles EC2 Network Fortress (`quarantine`, `authorize-ip`).
11. **`rds_cmd.go`**: Handles RDS Database Guardian (`snapshot`).
12. **`fix_cmd.go`**: Entry point for the Automated Remediation Engine.

## Internal Architecture (Expanded)

New packages introduced in Phase 4-8:

* **`internal/aws/`**: Dedicated clients for core AWS services.
  * `iam.go`: Users, Keys, Roles, Policies.
  * `s3.go`: Bucket management, encryption, public access blocks.
  * `ec2.go`: Security Groups, Quarantine logic.
  * `rds.go`: Snapshot management.
* **`internal/remediation/`**: The "Isis" Auto-Healing Engine (`engine.go`) mapping findings to fixes.
* **`internal/agent/`**: Interactive Mode logic (`interactive.go`) and Tool Registry (`tools.go`).

## Build System

A new shell script `build_all.sh` automates cross-compilation.

**Usage:**

```bash
./build_all.sh
```

**Outputs (`bin/` directory):**

* `guardian-cli-linux-amd64`
* `guardian-cli-linux-arm64`
* `guardian-cli-windows-amd64.exe`
* `guardian-cli-darwin-amd64` (Intel)
* `guardian-cli-darwin-arm64` (Apple Silicon)

## Testing

Tests are located in:

* `cmd/guardian-cli/main_test.go`: Integration tests for CLI commands (mocking execution).
* `scanners_test.go`: Unit tests for scanner registry and validation.
* `internal/auth/device_flow_test.go`: Tests for authentication logic.
* `internal/engine/flight_verification_test.go`: Performance/stress tests (`TestArcangelFlightEfficiency`).
* `scanners_bench_test.go`: Benchmarks.

**Running Tests:**

```bash
go test ./... -v
```

## Project Structure

```text
guardian_cli_go/
├── bin/                     # Compiled binaries (output of build_all.sh)
├── build_all.sh             # Cross-platform build script
├── cmd/
│   ├── guardian-cli/        # Main CLI application
│   │   ├── main.go          # Entry point
│   │   ├── scan_cmd.go      # Scan command logic
│   │   ├── list_cmd.go      # List command logic
│   │   ├── compliance_cmd.go# Compliance command logic
│   │   ├── report_cmd.go    # Report command logic
│   │   ├── profile.go       # Profiling logic
│   │   ├── misc_cmds.go     # Misc commands
│   │   └── commands/        # Admin/Auth/Simulate command implementations
│   └── flight-test/         # Auxiliary test tool
├── config/                  # Configuration loading (config.go)
├── docs/                    # Documentation
│   ├── NotebookLM/          # AI Context (This folder)
│   ├── CATEGORIES.md        # Scanner category details
│   ├── README.md            # Main user documentation
│   └── ...
├── internal/                # Internal packages
│   ├── auth/                # Authentication & Device Flow
│   ├── engine/              # Scanning engine core
│   ├── sandbox/             # Mock data for sandbox mode
│   └── ...
├── pkg/
│   └── grpc/                # Generated gRPC code (matrix.pb.go)
├── scanners.go              # Scanner registry and definitions
└── scanners_test.go         # Core tests
```

## gRPC & Protocol Buffers

The project uses gRPC for communicating with the Matrix Engine. Code is generated in `pkg/grpc/matrix.pb.go`. **DO NOT EDIT THIS FILE MANUALLY**.

## Critical Guidelines

* **Refactoring:** Keep file sizes small (under 250 lines).
* **Testing:** Maintain coverage. Run `go test ./...` after changes.
* **Formatting:** Use `go fmt`.
* **Linting:** Follow SonarLint recommendatons (Cognitive Complexity < 15).
