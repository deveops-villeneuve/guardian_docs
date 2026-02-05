---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_c5041f_TEMPORAL_RESTRUCTURING_PLAN"
original_path: "Project_Documentations/05_Design/Temporal/TEMPORAL_RESTRUCTURING_PLAN.md"
migration_date: "2026-01-31"
---

# Temporal Restructuring Plan

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/Temporal/TEMPORAL_RESTRUCTURING_PLAN.md`*

---

# Guardian Agent - Temporal-Inspired Restructuring Plan

> Implementação das melhorias inspiradas na estrutura Temporal.io

---

## 📋 Índice

1. [Examples Completo](#1-examples-completo)
2. [Documentar API (OpenAPI)](#2-documentar-api-openapi)
3. [Extrair guardian-api](#3-extrair-guardian-api)
4. [Criar guardian-sdk-python](#4-criar-guardian-sdk-python)

---

## 1. Examples Completo

### Objetivo

Criar diretório `examples/` rico com casos de uso práticos em múltiplas linguagens.

**Estimativa:** 2 dias

### Estrutura Proposta

```
examples/
├── README.md                      # Índice de todos exemplos
├── python/
│   ├── 01_basic_scan/
│   │   ├── README.md
│   │   └── main.py
│   ├── 02_decree_enforcement/
│   │   ├── README.md
│   │   └── main.py
│   ├── 03_custom_scanner/
│   │   ├── README.md
│   │   └── main.py
│   ├── 04_mcp_client/
│   │   ├── README.md
│   │   └── main.py
│   ├── 05_threat_intel/
│   │   ├── README.md
│   │   └── main.py
│   └── 06_report_generation/
│       ├── README.md
│       └── main.py
├── cli/
│   ├── 01_interactive_mode/
│   │   └── README.md
│   ├── 02_batch_operations/
│   │   └── README.md
│   └── 03_automation_scripts/
│       ├── daily_scan.sh
│       └── weekly_report.sh
├── terraform/
│   ├── 01_aws_security_baseline/
│   │   ├── main.tf
│   │   └── variables.tf
│   └── 02_guardian_deployment/
│       └── main.tf
├── kubernetes/
│   ├── 01_basic_deployment/
│   │   ├── deployment.yaml
│   │   └── service.yaml
│   └── 02_production_setup/
│       └── kustomization.yaml
└── integrations/
    ├── slack_webhook/
    │   └── main.py
    ├── jira_ticket/
    │   └── main.py
    └── servicenow_incident/
        └── main.py
```

### Exemplos Chave

#### 01_basic_scan/main.py

```python
"""
Guardian Agent - Basic Scan Example

Este exemplo demonstra como executar um scan básico de segurança
em uma conta AWS usando o Guardian Agent.
"""

import asyncio
from guardian_agent import GuardianClient

async def main():
    # Inicializar cliente
    client = GuardianClient(
        api_url="http://localhost:8000/v1",
        api_key="your-api-key"
    )

    # Executar scan
    result = await client.scan(
        account_id="123456789012",
        services=["s3", "ec2", "iam"],
        scan_type="full_discovery"
    )

    print(f"Scan ID: {result.scan_id}")
    print(f"Findings: {result.total_findings}")
    print(f"Critical: {result.critical_count}")

if __name__ == "__main__":
    asyncio.run(main())
```

#### 02_decree_enforcement/main.py

```python
"""
Guardian Agent - Decree Enforcement Example

Demonstra como buscar e aplicar decretos de segurança.
"""

import asyncio
from guardian_agent import GuardianClient

async def main():
    client = GuardianClient()

    # Buscar decretos de S3
    decrees = await client.decrees.search(
        service="s3",
        action="AUTO_REMEDIATE",
        risk_level="CRITICAL"
    )

    print(f"Found {len(decrees)} matching decrees")

    # Avaliar um recurso
    evaluation = await client.decrees.evaluate(
        resource_type="s3_bucket",
        resource_data={
            "ComplianceScore": 30,
            "SecurityIssues": ["PUBLIC_ACCESS", "DISABLED_ENCRYPTION"]
        }
    )

    print(f"Violations: {evaluation.violation_count}")
    print(f"Recommended action: {evaluation.recommended_action}")

    # Aplicar decreto (dry-run)
    if evaluation.violations:
        result = await client.decrees.apply(
            decree_id=evaluation.violations[0].decree_id,
            resource_id="my-bucket",
            dry_run=True
        )
        print(f"Dry run result: {result.message}")

if __name__ == "__main__":
    asyncio.run(main())
```

### Arquivos a Criar

| Arquivo | Descrição |
|---------|-----------|
| `examples/README.md` | Índice completo |
| `examples/python/*/README.md` | Doc por exemplo |
| `examples/python/*/main.py` | Código Python |
| `examples/cli/*/README.md` | Exemplos CLI |
| `examples/terraform/*.tf` | IaC examples |
| `examples/kubernetes/*.yaml` | K8s manifests |

---

## 2. Documentar API (OpenAPI)

### Objetivo

Criar especificação OpenAPI 3.0 completa para todas APIs REST.

**Estimativa:** 1-2 dias

### Estrutura Proposta

```
docs/api/
├── openapi/
│   ├── guardian-api.yaml      # Spec principal
│   ├── components/
│   │   ├── schemas.yaml       # Schemas compartilhados
│   │   ├── responses.yaml     # Responses padrão
│   │   ├── parameters.yaml    # Params comuns
│   │   └── security.yaml      # Security schemes
│   └── paths/
│       ├── scan.yaml          # /scan endpoints
│       ├── findings.yaml      # /findings endpoints
│       ├── compliance.yaml    # /compliance endpoints
│       ├── decrees.yaml       # /decrees endpoints
│       ├── accounts.yaml      # /accounts endpoints
│       └── reports.yaml       # /reports endpoints
├── grpc/
│   ├── guardian.proto         # Protobuf definitions
│   └── README.md              # gRPC usage guide
└── postman/
    └── Guardian_API.postman_collection.json
```

### OpenAPI Spec - guardian-api.yaml

```yaml
openapi: 3.0.3
info:
  title: Guardian Agent API
  description: |
    API para o Guardian Agent Enterprise - Plataforma de Segurança AWS.

    ## Autenticação
    Todas as requisições requerem um API key no header `X-API-Key`.

    ## Rate Limits
    - Standard: 100 req/min
    - Premium: 1000 req/min
    - Enterprise: Ilimitado
  version: 1.0.0
  contact:
    name: Guardian Security
    email: api@guardian-security.io
  license:
    name: Apache 2.0
    url: https://www.apache.org/licenses/LICENSE-2.0

servers:
  - url: http://localhost:8000/v1
    description: Local development
  - url: https://api.guardian-security.io/v1
    description: Production

security:
  - ApiKeyAuth: []

tags:
  - name: Scan
    description: Operações de scanning AWS
  - name: Findings
    description: Gerenciamento de findings
  - name: Compliance
    description: Scores e relatórios de compliance
  - name: Decrees
    description: Sistema de decretos de segurança
  - name: Accounts
    description: Gerenciamento de contas AWS
  - name: Reports
    description: Geração de relatórios

paths:
  /scan:
    $ref: 'paths/scan.yaml#/scan'
  /scan/{scan_id}:
    $ref: 'paths/scan.yaml#/scan_by_id'
  /findings:
    $ref: 'paths/findings.yaml#/findings'
  /findings/{finding_id}:
    $ref: 'paths/findings.yaml#/finding_by_id'
  /compliance/summary:
    $ref: 'paths/compliance.yaml#/compliance_summary'
  /decrees:
    $ref: 'paths/decrees.yaml#/decrees'
  /decrees/{decree_id}:
    $ref: 'paths/decrees.yaml#/decree_by_id'
  /decrees/evaluate:
    $ref: 'paths/decrees.yaml#/decree_evaluate'
  /decrees/{decree_id}/apply:
    $ref: 'paths/decrees.yaml#/decree_apply'
  /accounts:
    $ref: 'paths/accounts.yaml#/accounts'
  /reports/generate:
    $ref: 'paths/reports.yaml#/generate_report'

components:
  securitySchemes:
    ApiKeyAuth:
      type: apiKey
      in: header
      name: X-API-Key
      description: API key para autenticação
    BearerAuth:
      type: http
      scheme: bearer
      bearerFormat: JWT
```

### Endpoints Principais

#### paths/decrees.yaml

```yaml
decrees:
  get:
    tags: [Decrees]
    summary: Listar decretos
    description: Busca decretos com filtros opcionais
    operationId: listDecrees
    parameters:
      - name: service
        in: query
        schema:
          type: string
        description: Filtrar por serviço AWS
      - name: action
        in: query
        schema:
          type: string
          enum: [AUTO_REMEDIATE, TERMINATE, BLOCK, FLAG_ONLY]
      - name: risk_level
        in: query
        schema:
          type: string
          enum: [CRITICAL, HIGH, MEDIUM, LOW]
      - name: limit
        in: query
        schema:
          type: integer
          default: 50
    responses:
      '200':
        description: Lista de decretos
        content:
          application/json:
            schema:
              type: object
              properties:
                count:
                  type: integer
                decrees:
                  type: array
                  items:
                    $ref: '#/components/schemas/Decree'

decree_evaluate:
  post:
    tags: [Decrees]
    summary: Avaliar recurso contra decretos
    operationId: evaluateResource
    requestBody:
      required: true
      content:
        application/json:
          schema:
            type: object
            required: [resource_type, resource_data]
            properties:
              resource_type:
                type: string
                example: s3_bucket
              resource_data:
                type: object
                example:
                  ComplianceScore: 30
                  SecurityIssues: ["PUBLIC_ACCESS"]
    responses:
      '200':
        description: Resultado da avaliação
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/EvaluationResult'
```

### Ferramentas Recomendadas

| Ferramenta | Uso |
|------------|-----|
| Swagger UI | Documentação interativa |
| Redoc | Documentação estática |
| Postman | Collection para testes |
| Stoplight | Design-first API |

---

## 3. Extrair guardian-api

### Objetivo

Criar repositório separado `guardian-api` com definições de API (Protobuf + OpenAPI).

**Estimativa:** 1 dia

### Estrutura do Novo Repositório

```
guardian-api/
├── README.md
├── LICENSE
├── buf.yaml                    # Buf configuration
├── buf.gen.yaml               # Code generation config
├── proto/
│   └── guardian/
│       └── v1/
│           ├── common.proto
│           ├── scan.proto
│           ├── findings.proto
│           ├── compliance.proto
│           ├── decrees.proto
│           ├── accounts.proto
│           └── reports.proto
├── openapi/
│   ├── guardian-api.yaml
│   └── components/
│       └── schemas.yaml
├── generated/
│   ├── python/
│   │   └── guardian_api/
│   ├── go/
│   │   └── guardianapi/
│   └── typescript/
│       └── guardian-api/
└── Makefile
```

### Proto Definitions

#### proto/guardian/v1/decrees.proto

```protobuf
syntax = "proto3";

package guardian.v1;

option go_package = "github.com/guardian-security/guardian-api/generated/go/guardianapi";
option java_package = "io.guardian.api.v1";

import "google/protobuf/timestamp.proto";
import "google/protobuf/struct.proto";

// DecreeService provides decree management operations
service DecreeService {
  // Search decrees by criteria
  rpc SearchDecrees(SearchDecreesRequest) returns (SearchDecreesResponse);

  // Get decree by ID
  rpc GetDecree(GetDecreeRequest) returns (Decree);

  // Get decree statistics
  rpc GetDecreeStats(GetDecreeStatsRequest) returns (DecreeStats);

  // Evaluate resource against decrees
  rpc EvaluateResource(EvaluateResourceRequest) returns (EvaluationResult);

  // Apply decree to resource
  rpc ApplyDecree(ApplyDecreeRequest) returns (ApplyDecreeResponse);
}

message Decree {
  string id = 1;
  string name = 2;
  string description = 3;
  string category = 4;
  string service = 5;
  string operation = 6;
  ActionType action = 7;
  string priority = 8;
  RiskLevel risk_level = 9;
  string status = 10;
  google.protobuf.Struct trigger_condition = 11;
  google.protobuf.Struct remediation = 12;
  google.protobuf.Timestamp created_at = 13;
  bool is_auto_generated = 14;
}

enum ActionType {
  ACTION_TYPE_UNSPECIFIED = 0;
  ACTION_TYPE_AUTO_REMEDIATE = 1;
  ACTION_TYPE_TERMINATE = 2;
  ACTION_TYPE_BLOCK = 3;
  ACTION_TYPE_FLAG_ONLY = 4;
}

enum RiskLevel {
  RISK_LEVEL_UNSPECIFIED = 0;
  RISK_LEVEL_CRITICAL = 1;
  RISK_LEVEL_HIGH = 2;
  RISK_LEVEL_MEDIUM = 3;
  RISK_LEVEL_LOW = 4;
}

message SearchDecreesRequest {
  optional string service = 1;
  optional ActionType action = 2;
  optional RiskLevel risk_level = 3;
  optional string batch = 4;
  int32 limit = 5;
}

message SearchDecreesResponse {
  int32 count = 1;
  repeated Decree decrees = 2;
}

message EvaluateResourceRequest {
  string resource_type = 1;
  google.protobuf.Struct resource_data = 2;
}

message EvaluationResult {
  string resource_type = 1;
  int32 applicable_decrees = 2;
  repeated Violation violations = 3;
  int32 violation_count = 4;
  ActionType recommended_action = 5;
}

message Violation {
  string decree_id = 1;
  string name = 2;
  ActionType action = 3;
  RiskLevel risk_level = 4;
}

message ApplyDecreeRequest {
  string decree_id = 1;
  string resource_id = 2;
  bool dry_run = 3;
}

message ApplyDecreeResponse {
  string decree_id = 1;
  string resource_id = 2;
  ActionType action = 3;
  bool dry_run = 4;
  string status = 5;
  string message = 6;
}

message GetDecreeRequest {
  string decree_id = 1;
}

message GetDecreeStatsRequest {}

message DecreeStats {
  int32 total_decrees = 1;
  map<string, int32> by_action = 2;
  map<string, int32> by_risk_level = 3;
  map<string, int32> by_batch = 4;
  map<string, int32> top_services = 5;
}
```

### Makefile

```makefile
.PHONY: generate lint clean

BUF_VERSION := 1.30.0
PROTOC_VERSION := 25.0

generate:
 buf generate

lint:
 buf lint
 buf breaking --against '.git#branch=main'

clean:
 rm -rf generated/

install-deps:
 go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
 go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
 pip install grpcio-tools mypy-protobuf
 npm install -g @bufbuild/protoc-gen-es
```

### GitHub Workflow

```yaml
# .github/workflows/generate.yaml
name: Generate Code

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  generate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: bufbuild/buf-setup-action@v1
      - run: buf generate
      - run: buf lint
```

---

## 4. Criar guardian-sdk-python

### Objetivo

SDK Python oficial para integração com Guardian Agent.

**Estimativa:** 2-3 dias

### Estrutura do SDK

```
guardian-sdk-python/
├── README.md
├── LICENSE
├── pyproject.toml
├── Makefile
├── src/
│   └── guardian/
│       ├── __init__.py
│       ├── client.py           # Cliente principal
│       ├── config.py           # Configurações
│       ├── exceptions.py       # Exceções customizadas
│       ├── models/
│       │   ├── __init__.py
│       │   ├── scan.py         # Modelos de scan
│       │   ├── finding.py      # Modelos de findings
│       │   ├── compliance.py   # Modelos de compliance
│       │   ├── decree.py       # Modelos de decretos
│       │   └── report.py       # Modelos de reports
│       ├── services/
│       │   ├── __init__.py
│       │   ├── scan_service.py
│       │   ├── findings_service.py
│       │   ├── compliance_service.py
│       │   ├── decree_service.py
│       │   └── report_service.py
│       └── utils/
│           ├── __init__.py
│           ├── http.py         # HTTP client
│           └── auth.py         # Authentication
├── tests/
│   ├── __init__.py
│   ├── conftest.py
│   ├── test_client.py
│   ├── test_scan_service.py
│   ├── test_decree_service.py
│   └── fixtures/
│       └── responses.json
├── examples/
│   ├── basic_scan.py
│   ├── decree_enforcement.py
│   └── report_generation.py
└── docs/
    ├── getting-started.md
    ├── authentication.md
    ├── scanning.md
    ├── decrees.md
    └── api-reference.md
```

### Implementação Principal

#### src/guardian/**init**.py

```python
"""
Guardian SDK for Python

Official Python SDK for Guardian Agent Enterprise.
"""

from guardian.client import GuardianClient
from guardian.config import GuardianConfig
from guardian.exceptions import (
    GuardianError,
    AuthenticationError,
    ResourceNotFoundError,
    RateLimitError,
)

__version__ = "0.1.0"
__all__ = [
    "GuardianClient",
    "GuardianConfig",
    "GuardianError",
    "AuthenticationError",
    "ResourceNotFoundError",
    "RateLimitError",
]
```

#### src/guardian/client.py

```python
"""
Guardian Client - Main entry point for the SDK.
"""

from typing import Optional

from guardian.config import GuardianConfig
from guardian.services.scan_service import ScanService
from guardian.services.findings_service import FindingsService
from guardian.services.compliance_service import ComplianceService
from guardian.services.decree_service import DecreeService
from guardian.services.report_service import ReportService
from guardian.utils.http import HTTPClient


class GuardianClient:
    """
    Main client for interacting with Guardian Agent API.

    Example:
        >>> client = GuardianClient(api_key="your-api-key")
        >>> scan = await client.scan.start(account_id="123456789012")
        >>> findings = await client.findings.list(severity="CRITICAL")
    """

    def __init__(
        self,
        api_key: Optional[str] = None,
        api_url: Optional[str] = None,
        config: Optional[GuardianConfig] = None,
    ):
        """
        Initialize Guardian Client.

        Args:
            api_key: API key for authentication (or use GUARDIAN_API_KEY env var)
            api_url: API base URL (default: http://localhost:8000/v1)
            config: GuardianConfig instance for advanced configuration
        """
        self._config = config or GuardianConfig(
            api_key=api_key,
            api_url=api_url,
        )
        self._http = HTTPClient(self._config)

        # Initialize services
        self.scan = ScanService(self._http)
        self.findings = FindingsService(self._http)
        self.compliance = ComplianceService(self._http)
        self.decrees = DecreeService(self._http)
        self.reports = ReportService(self._http)

    async def __aenter__(self):
        """Async context manager entry."""
        return self

    async def __aexit__(self, exc_type, exc_val, exc_tb):
        """Async context manager exit."""
        await self.close()

    async def close(self):
        """Close HTTP connections."""
        await self._http.close()

    async def health_check(self) -> dict:
        """Check API health status."""
        return await self._http.get("/health")
```

#### src/guardian/services/decree_service.py

```python
"""
Decree Service - Manage security decrees.
"""

from typing import Optional, Any

from guardian.models.decree import (
    Decree,
    DecreeSearchResult,
    DecreeStats,
    EvaluationResult,
    ApplyResult,
)
from guardian.utils.http import HTTPClient


class DecreeService:
    """
    Service for managing security decrees.

    Example:
        >>> decrees = await client.decrees.search(service="s3", action="AUTO_REMEDIATE")
        >>> stats = await client.decrees.stats()
    """

    def __init__(self, http: HTTPClient):
        self._http = http

    async def search(
        self,
        service: Optional[str] = None,
        action: Optional[str] = None,
        risk_level: Optional[str] = None,
        batch: Optional[str] = None,
        limit: int = 50,
    ) -> DecreeSearchResult:
        """
        Search decrees by criteria.

        Args:
            service: AWS service name (s3, ec2, iam, etc.)
            action: Action type (AUTO_REMEDIATE, TERMINATE, BLOCK, FLAG_ONLY)
            risk_level: Risk level (CRITICAL, HIGH, MEDIUM, LOW)
            batch: Batch category
            limit: Maximum results (default 50)

        Returns:
            DecreeSearchResult with matching decrees
        """
        params = {}
        if service:
            params["service"] = service
        if action:
            params["action"] = action
        if risk_level:
            params["risk_level"] = risk_level
        if batch:
            params["batch"] = batch
        params["limit"] = limit

        response = await self._http.get("/decrees", params=params)
        return DecreeSearchResult.from_dict(response)

    async def get(self, decree_id: str) -> Decree:
        """
        Get decree by ID.

        Args:
            decree_id: Decree ID (e.g., "DEC-00100")

        Returns:
            Decree object
        """
        response = await self._http.get(f"/decrees/{decree_id}")
        return Decree.from_dict(response["decree"])

    async def stats(self) -> DecreeStats:
        """
        Get decree statistics.

        Returns:
            DecreeStats with counts by action, risk, batch, and service
        """
        response = await self._http.get("/decrees/stats")
        return DecreeStats.from_dict(response)

    async def evaluate(
        self,
        resource_type: str,
        resource_data: dict[str, Any],
    ) -> EvaluationResult:
        """
        Evaluate a resource against applicable decrees.

        Args:
            resource_type: AWS resource type (s3_bucket, ec2_instance, etc.)
            resource_data: Resource data with ComplianceScore, SecurityIssues, etc.

        Returns:
            EvaluationResult with violations and recommended action
        """
        payload = {
            "resource_type": resource_type,
            "resource_data": resource_data,
        }
        response = await self._http.post("/decrees/evaluate", json=payload)
        return EvaluationResult.from_dict(response)

    async def apply(
        self,
        decree_id: str,
        resource_id: str,
        dry_run: bool = True,
    ) -> ApplyResult:
        """
        Apply a decree to a resource.

        Args:
            decree_id: Decree ID to apply
            resource_id: Target resource ID
            dry_run: If True, simulate without actual enforcement (default: True)

        Returns:
            ApplyResult with application status
        """
        payload = {
            "resource_id": resource_id,
            "dry_run": dry_run,
        }
        response = await self._http.post(f"/decrees/{decree_id}/apply", json=payload)
        return ApplyResult.from_dict(response)
```

#### src/guardian/models/decree.py

```python
"""
Decree models.
"""

from dataclasses import dataclass
from typing import Optional, Any
from datetime import datetime


@dataclass
class Decree:
    """Represents a security decree."""

    id: str
    name: str
    description: str
    category: str
    service: str
    operation: str
    action: str
    priority: str
    risk_level: str
    status: str
    trigger_condition: dict[str, Any]
    remediation: Optional[dict[str, Any]]
    created_at: Optional[datetime]
    is_auto_generated: bool

    @classmethod
    def from_dict(cls, data: dict) -> "Decree":
        return cls(
            id=data["id"],
            name=data["name"],
            description=data.get("description", ""),
            category=data.get("category", ""),
            service=data.get("service", ""),
            operation=data.get("operation", ""),
            action=data["action"],
            priority=data.get("priority", "MEDIUM"),
            risk_level=data.get("risk_level", "MEDIUM"),
            status=data.get("status", "DRAFT"),
            trigger_condition=data.get("trigger_condition", {}),
            remediation=data.get("remediation"),
            created_at=datetime.fromisoformat(data["created_at"]) if data.get("created_at") else None,
            is_auto_generated=data.get("is_auto_generated", False),
        )


@dataclass
class DecreeSearchResult:
    """Result of decree search."""

    count: int
    decrees: list[Decree]

    @classmethod
    def from_dict(cls, data: dict) -> "DecreeSearchResult":
        return cls(
            count=data["count"],
            decrees=[Decree.from_dict(d) for d in data["decrees"]],
        )


@dataclass
class DecreeStats:
    """Decree statistics."""

    total_decrees: int
    by_action: dict[str, int]
    by_risk_level: dict[str, int]
    by_batch: dict[str, int]
    top_services: dict[str, int]

    @classmethod
    def from_dict(cls, data: dict) -> "DecreeStats":
        return cls(
            total_decrees=data["total_decrees"],
            by_action=data.get("by_action", {}),
            by_risk_level=data.get("by_risk_level", {}),
            by_batch=data.get("by_batch", {}),
            top_services=data.get("top_services", {}),
        )


@dataclass
class Violation:
    """Decree violation."""

    decree_id: str
    name: str
    action: str
    risk_level: str


@dataclass
class EvaluationResult:
    """Result of resource evaluation."""

    resource_type: str
    applicable_decrees: int
    violations: list[Violation]
    violation_count: int
    recommended_action: str

    @classmethod
    def from_dict(cls, data: dict) -> "EvaluationResult":
        return cls(
            resource_type=data["resource_type"],
            applicable_decrees=data["applicable_decrees"],
            violations=[
                Violation(
                    decree_id=v["decree_id"],
                    name=v["name"],
                    action=v["action"],
                    risk_level=v["risk_level"],
                )
                for v in data.get("violations", [])
            ],
            violation_count=data["violation_count"],
            recommended_action=data["recommended_action"],
        )


@dataclass
class ApplyResult:
    """Result of decree application."""

    decree_id: str
    resource_id: str
    action: str
    dry_run: bool
    status: str
    message: str

    @classmethod
    def from_dict(cls, data: dict) -> "ApplyResult":
        return cls(
            decree_id=data["decree_id"],
            resource_id=data["resource_id"],
            action=data["action"],
            dry_run=data["dry_run"],
            status=data["status"],
            message=data["message"],
        )
```

### pyproject.toml

```toml
[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[project]
name = "guardian-sdk"
version = "0.1.0"
description = "Official Python SDK for Guardian Agent Enterprise"
readme = "README.md"
license = "Apache-2.0"
requires-python = ">=3.10"
authors = [
    { name = "Guardian Security", email = "sdk@guardian-security.io" },
]
classifiers = [
    "Development Status :: 4 - Beta",
    "Intended Audience :: Developers",
    "License :: OSI Approved :: Apache Software License",
    "Programming Language :: Python :: 3.10",
    "Programming Language :: Python :: 3.11",
    "Programming Language :: Python :: 3.12",
    "Topic :: Security",
]
keywords = ["guardian", "security", "aws", "compliance", "sdk"]

dependencies = [
    "httpx>=0.25.0",
    "pydantic>=2.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=7.0.0",
    "pytest-asyncio>=0.21.0",
    "pytest-cov>=4.0.0",
    "mypy>=1.0.0",
    "ruff>=0.1.0",
]

[project.urls]
Homepage = "https://github.com/guardian-security/guardian-sdk-python"
Documentation = "https://docs.guardian-security.io/sdk/python"
Repository = "https://github.com/guardian-security/guardian-sdk-python"

[tool.hatch.build.targets.wheel]
packages = ["src/guardian"]

[tool.ruff]
line-length = 100
select = ["E", "F", "I", "N", "W"]

[tool.mypy]
python_version = "3.10"
strict = true
```

---

## 📅 Timeline Consolidado

| Item | Dias | Prioridade |
|------|------|------------|
| Examples completo | 2 | P0 |
| OpenAPI docs | 2 | P0 |
| Extrair guardian-api | 1 | P1 |
| guardian-sdk-python | 3 | P1 |
| **Total** | **8 dias** | |

---

## 🎯 Checklist de Implementação

- [ ] **Examples**
  - [ ] Criar estrutura `examples/`
  - [ ] 6 exemplos Python
  - [ ] 3 exemplos CLI
  - [ ] 2 exemplos Terraform
  - [ ] 2 exemplos Kubernetes
  - [ ] README com índice

- [ ] **OpenAPI**
  - [ ] guardian-api.yaml principal
  - [ ] Components (schemas, responses)
  - [ ] Paths por recurso
  - [ ] Postman collection
  - [ ] Integrar Swagger UI

- [ ] **guardian-api**
  - [ ] Criar repositório
  - [ ] Proto definitions
  - [ ] Buf configuration
  - [ ] Code generation
  - [ ] CI/CD workflow

- [ ] **guardian-sdk-python**
  - [ ] Criar repositório
  - [ ] Client principal
  - [ ] Services (scan, findings, decrees)
  - [ ] Models (Pydantic)
  - [ ] Tests (pytest)
  - [ ] Docs
  - [ ] Publish to PyPI

---

*Plano: Temporal-Inspired Restructuring v1.0*
*Data: 2026-01-03*
