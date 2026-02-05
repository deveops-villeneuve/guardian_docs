# 🧪 ATDD: Microservice - FINANCE

> **Layer**: Microservices
> **Component**: FINANCE (FinOps/Cost)
> **Status**: 🟡 Planned

## 🎯 Objective

Ensure the FinOps service initializes and correctly parses cost data formats.

## 📋 Scenarios

### 1. Smoke Tests (Health)

- **Startup**: Service initializes.
- **Imports**: `pandas`/`numpy` (if used) are available.

### 2. Logic (Matrix)

- **Cost calc**: `calculate_hourly_cost(price, hours)` returns correct float.
- **Report Parsing**: Can parse a mock AWS Cost & Usage Report (CSV/JSON).

### 3. Integration (Real)

- **Pricing API**: Can query AWS Pricing API (if configured) or mock it.
