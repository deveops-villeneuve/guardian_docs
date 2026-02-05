---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_731414_TESTING"
original_path: "Project_Documentations/18_Guardian_CLI/docs/TESTING.md"
migration_date: "2026-01-31"
---

# Testing

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/18_Guardian_CLI/docs/TESTING.md`*

---

# Guardian CLI Tests Documentation

## Overview

This document describes the test structure and how to run tests for both Go and Python CLI implementations.

## Test Structure

```
guardian_cli_go/
├── scanners_test.go         # Unit tests for scanners.go
├── scanners_bench_test.go   # Benchmark tests
└── cmd/guardian-cli/
    └── main_test.go         # CLI integration tests

guardian_cli_python/
└── tests/
    ├── __init__.py
    ├── conftest.py          # Pytest configuration
    └── test_scanners.py     # Unit tests for scanners.py
```

## Running Tests

### Go CLI Tests

```bash
cd Podman/infrastructure/guardian_cli_go

# Run all tests
go test -v ./...

# Run with coverage
go test -v -cover ./...

# Run benchmarks
go test -bench=. -benchmem ./...

# Run specific test
go test -v -run TestGetCategory ./...

# Generate coverage report
go test -coverprofile=coverage.out ./...
go tool cover -html=coverage.out
```

### Python CLI Tests

```bash
cd Podman/infrastructure/guardian_cli_python

# Run all tests
pytest tests/ -v

# Run with coverage
pytest tests/ -v --cov=. --cov-report=html

# Run specific test class
pytest tests/test_scanners.py::TestCategories -v

# Run with markers
pytest tests/ -v -m unit
```

## Test Categories

### Go Tests

| File | Type | Description |
|------|------|-------------|
| `scanners_test.go` | Unit | Tests for scanner validation, categories |
| `scanners_bench_test.go` | Benchmark | Performance benchmarks |
| `main_test.go` | Integration | CLI command tests |

### Python Tests

| File | Type | Description |
|------|------|-------------|
| `test_scanners.py` | Unit | Tests for scanner functions |
| `conftest.py` | Config | Pytest fixtures and configuration |

## Test Coverage

### Expected Coverage Targets

| Component | Minimum | Target |
|-----------|:-------:|:------:|
| Scanners module | 80% | 90% |
| CLI commands | 70% | 85% |

## Benchmarks (Go)

```bash
# Run all benchmarks
go test -bench=. -benchmem ./...

# Output example:
BenchmarkIsValidScanner-8      50000000    25.3 ns/op    0 B/op    0 allocs/op
BenchmarkValidateScanners-8     2000000   892 ns/op    288 B/op    6 allocs/op
BenchmarkGetCategoryNames-8     1000000  1234 ns/op    768 B/op    1 allocs/op
```

## Profiling with pprof

```bash
# CPU profile during tests
go test -cpuprofile=cpu.prof -bench=. ./...

# Analyze
go tool pprof cpu.prof
```

## CI Integration

Tests are run automatically in CI pipelines:

```yaml
# Go tests
- name: Test Go CLI
  run: |
    cd Podman/infrastructure/guardian_cli_go
    go test -v -cover ./...

# Python tests
- name: Test Python CLI
  run: |
    cd Podman/infrastructure/guardian_cli_python
    pytest tests/ -v --cov
```
