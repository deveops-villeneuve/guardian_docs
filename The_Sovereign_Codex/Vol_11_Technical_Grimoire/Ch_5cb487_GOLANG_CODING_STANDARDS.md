---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_5cb487_GOLANG_CODING_STANDARDS"
original_path: "Project_Documentations/08_Technical/GOLANG_CODING_STANDARDS.md"
migration_date: "2026-01-31"
---

# Golang Coding Standards

> *From 📖 Grimório Técnico | Source: `Project_Documentations/08_Technical/GOLANG_CODING_STANDARDS.md`*

---

# Golang Coding Standards & Best Practices
Version 1.0 (2025-12-25)

## 1. General Principles
- **Simplicity**: Clear code is better than clever code.
- **Explicit**: Avoid magic. Explicit error handling, explicit dependencies.
- **Composition**: Use small interfaces and composition over inheritance.
- **Concurrency**: Use `context` for cancellation and timeouts.
- **Standard Library**: Prefer stdlib over 3rd party for simple tasks.

## 2. Project Layout
We follow the standard Go project layout:
- `cmd/`: Main applications (entry points).
- `pkg/`: Library code that is safe for external use.
- `internal/`: Private library code (enforced by compiler).
- `api/`: OpenAPI/Swagger specs, JSON schemas.
- `configs/`: Configuration file templates.

## 3. Style & Formatting
- **Formatting**: ALWAYS run `gofmt` (or `goimports`) before committing.
- **Line Length**: Soft limit of 100-120 chars, but readability rules.
- **Naming**:
  - `MixedCase` for public (exported) identifiers.
  - `mixedCase` for private (unexported) identifiers.
  - Short names for local variables (`i`, `ctx`, `err`).
  - Update abbreviations: `ID`, `HTTP`, `URL` (not `Id`, `Http`, `Url`).
- **Imports**: Group imports into Stdlib, External, Local.

## 4. Error Handling
- **Wrapping**: Use `fmt.Errorf("...: %w", err)` to wrap errors.
- **Checking**: Errors are values. Always check them immediately.
- **Panic**: AVOID panics in library code. Use only for unrecoverable startup errors in `main`.
- **Sentinel Errors**: Define `var ErrNotFound = errors.New("...")` for typed errors.

## 5. Concurrency
- **Context**: Pass `context.Context` as the first argument to any function that does I/O or long operations.
- **Goroutines**: Never start a goroutine without knowing how it will stop. Use `WaitGroup` or `errgroup` for synchronization.
- **Mutexes**: Use `sync.Mutex` to protect shared state. Prefer channels for communication.
- **Safety**: Run tests with `-race` to detect race conditions.

## 6. Testing
- **Framework**: Use standard `testing` package.
- **Pattern**: Use Table-Driven Tests for multiple scenarios.
- **Parallelism**: Use `t.Parallel()` where appropriate.
- **Subtests**: Use `t.Run("description", func(t *testing.T) { ... })`.
- **Mocks**: Use interfaces to mock dependencies. Generate mocks if needed.

### Example Table-Driven Test
```go
func TestAdd(t *testing.T) {
    tests := []struct {
        name     string
        a, b     int
        expected int
    }{
        {"positive", 2, 2, 4},
        {"negative", -1, -1, -2},
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            if got := Add(tt.a, tt.b); got != tt.expected {
                t.Errorf("Add(%d, %d) = %d; want %d", tt.a, tt.b, got, tt.expected)
            }
        })
    }
}
```

## 7. Linting
- **Tool**: `golangci-lint` is the standard.
- **Configuration**: Respect `.golangci.yml` if present.
- **Mandatory Checks**: `errcheck`, `govet`, `staticcheck`, `goimports`.

## 8. AWS SDK Implementation
- **Version**: Use `aws-sdk-go-v2`.
- **Configuration**: Load config via `config.LoadDefaultConfig`.
- **Typed Config**: Use `aws.Config` struct.
- **Interfaces**: Accept Service Interface (e.g., `s3.Client`) instead of concrete types for easier mocking.
