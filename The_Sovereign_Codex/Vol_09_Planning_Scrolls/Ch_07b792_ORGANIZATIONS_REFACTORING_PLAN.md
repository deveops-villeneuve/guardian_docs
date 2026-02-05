---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_07b792_ORGANIZATIONS_REFACTORING_PLAN"
original_path: "Project_Documentations/10_Planning/ORGANIZATIONS_REFACTORING_PLAN.md"
migration_date: "2026-01-31"
---

# Organizations Refactoring Plan

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/ORGANIZATIONS_REFACTORING_PLAN.md`*

---

# Organizations Scanner Refactoring - Implementation Plan

## Executive Summary

Refactor the monolithic `OrganizationsScanner` (510 lines) into specialized sub-scanners using the Composite Design Pattern, following the proven pattern from EC2Scanner and IAMScanner refactorings.

## Current State Analysis

### OrganizationsScanner Structure (510 lines)

**Main Components Identified:**
1. **Organization Info** (~30 lines) - Organization metadata and configuration
2. **Accounts** (~120 lines) - AWS accounts with compliance scoring
3. **Roots** (~90 lines) - Organization roots with policy analysis
4. **Organizational Units (OUs)** (~60 lines) - OU structure and hierarchy
5. **Service Control Policies (SCPs)** (~100 lines) - Policy management and risk analysis
6. **Policy Targets** (~40 lines) - SCP attachment points
7. **Statistics & Intelligence** (~70 lines) - Aggregated compliance metrics

### Key Observations

- **Global service**: Organizations is region-independent (uses us-east-1)
- **Heavy intelligence features**: Compliance scoring, risk analysis, security issue detection
- **Complex pagination**: Custom `_list_with_pagination` helper
- **Multi-tier scanning**: 7 distinct tiers of data collection
- **Compliance scoring**: Per-resource and aggregated metrics

### Intelligence Features to Preserve

1. **Account Analysis**:
   - Suspended account detection (CRITICAL)
   - Unmanaged account detection (HIGH)
   - Compliance scoring (0-100)

2. **Root Analysis**:
   - Disabled policy types detection
   - Policy violation tracking

3. **OU Analysis**:
   - Missing OU structure detection
   - Governance adequacy checks

4. **SCP Analysis**:
   - Dangerous SCP detection (FullAWSAccess)
   - Access restriction validation

5. **Global Statistics**:
   - Total accounts, suspended, unmanaged
   - Missing OUs, dangerous SCPs
   - Average compliance score

## Proposed Architecture

### Composite Pattern Structure

```
OrganizationsScanner (Composite)
├── OrganizationInfoScanner
├── OrganizationAccountScanner
├── OrganizationRootScanner
├── OrganizationOUScanner
├── OrganizationSCPScanner
├── OrganizationPolicyTargetScanner
└── OrganizationStatisticsScanner
```

## Implementation Phases

### Phase 1: Analysis & Planning ✅

- [x] Analyze current OrganizationsScanner structure
- [x] Identify components for extraction
- [x] Create implementation plan

### Phase 2: Base Infrastructure

**Goal**: Create foundation for Organizations sub-scanners

#### 2.1 Create Directory Structure

```
src/guardian_agent/scanner/management/organizations/
├── __init__.py
├── main.py                          # OrganizationsScanner (Composite)
├── base_sub_scanner.py              # BaseOrganizationsSubScanner
├── organization_info.py             # OrganizationInfoScanner
├── accounts.py                      # OrganizationAccountScanner
├── roots.py                         # OrganizationRootScanner
├── organizational_units.py          # OrganizationOUScanner
├── service_control_policies.py     # OrganizationSCPScanner
├── policy_targets.py                # OrganizationPolicyTargetScanner
├── statistics.py                    # OrganizationStatisticsScanner
└── legacy_organizations_scanner.py  # Temporary - will be removed
```

#### 2.2 Create BaseOrganizationsSubScanner

```python
from typing import Any, Dict
import logging
from ...base_scanner import BaseScannerWithErrorHandling

class BaseOrganizationsSubScanner(BaseScannerWithErrorHandling):
    """Base class for Organizations sub-scanners."""

    def get_service_name(self) -> str:
        return "organizations"

    def scan(self, regions: list[str]) -> Dict[str, Any]:
        """Organizations is global - use us-east-1."""
        return self.scan_organizations()

    def scan_organizations(self) -> Dict[str, Any]:
        """Override this method in sub-scanners."""
        raise NotImplementedError

    def _list_with_pagination(self, client, method_name, result_key, operation_desc, **params):
        """Helper for pagination with error handling."""
        # Copy from current scanner
```

#### 2.3 Create OrganizationsScanner Composite

```python
from ...composite_scanner import CompositeScanner
from .organization_info import OrganizationInfoScanner
from .accounts import OrganizationAccountScanner
# ... other imports

class OrganizationsScanner(CompositeScanner):
    """Composite scanner for AWS Organizations service."""

    def get_service_name(self) -> str:
        return "organizations"

    def _register_sub_scanners(self):
        self.register_scanner(OrganizationInfoScanner)
        self.register_scanner(OrganizationAccountScanner)
        # ... register others
```

### Phase 3: Core Components Extraction

#### 3.1 OrganizationInfoScanner

**Responsibilities:**
- Describe organization
- Get organization metadata
- Region information

**Key Data:**
- `organization_info`: Organization details

**Estimated Lines**: ~50

**Code Structure:**
```python
def scan_organizations(self) -> Dict[str, Any]:
    client = self.session.client("organizations", region_name="us-east-1")
    org_data = {}

    try:
        org_response = client.describe_organization()
        org_info = org_response.get('Organization', {})
        org_info['Region'] = 'us-east-1'
        org_data["organization_info"] = org_info
    except Exception as e:
        logging.error(f"Error getting organization info: {e}")
        org_data["organization_info"] = {}

    return org_data
```

#### 3.2 OrganizationAccountScanner

**Responsibilities:**
- List all accounts
- Analyze account status (SUSPENDED detection)
- Analyze joined method (UNMANAGED detection)
- Calculate per-account compliance score
- Identify security issues

**Key Data:**
- `accounts`: List of accounts with intelligence

**Intelligence Features:**
- Suspended account detection (CRITICAL)
- Unmanaged account detection (HIGH)
- Compliance scoring (0-100)
- Security issue tracking

**Estimated Lines**: ~150

**Code Structure:**
```python
def scan_organizations(self) -> Dict[str, Any]:
    client = self.session.client("organizations", region_name="us-east-1")
    org_data = {"accounts": []}

    accounts = self._list_with_pagination(
        client, 'list_accounts', 'Accounts', 'accounts'
    )

    for account in accounts:
        account_compliance_score = 100
        security_issues = []

        # Intelligence: Suspended accounts
        if account.get('Status') == 'SUSPENDED':
            logging.error(f"🔴 SUSPENDED ACCOUNT: {account.get('Name')}")
            security_issues.append('SUSPENDED_ACCOUNT')
            account_compliance_score -= 50

        # Intelligence: Unmanaged accounts
        if account.get('JoinedMethod') == 'CREATED':
            logging.warning(f"⚠️ UNMANAGED ACCOUNT: {account.get('Name')}")
            security_issues.append('UNMANAGED_ACCOUNT')
            account_compliance_score -= 30

        account['SecurityIssues'] = security_issues
        account['ComplianceScore'] = max(0, account_compliance_score)
        account['Region'] = 'us-east-1'

        org_data["accounts"].append(account)

    return org_data
```

#### 3.3 OrganizationRootScanner

**Responsibilities:**
- List organization roots
- Analyze policy types status
- Detect disabled policies
- Calculate compliance score

**Key Data:**
- `roots`: List of roots with policy analysis

**Intelligence Features:**
- Disabled policy types detection
- Policy violation tracking

**Estimated Lines**: ~100

#### 3.4 OrganizationOUScanner

**Responsibilities:**
- List organizational units
- Detect missing OU structure
- Analyze OU hierarchy

**Key Data:**
- `organizational_units`: List of OUs

**Intelligence Features:**
- Missing OU detection (governance gap)

**Estimated Lines**: ~80

### Phase 4: Advanced Components

#### 4.1 OrganizationSCPScanner

**Responsibilities:**
- List Service Control Policies
- Analyze SCP risk (FullAWSAccess detection)
- Identify dangerous policies
- Calculate compliance score

**Key Data:**
- `service_control_policies`: List of SCPs with risk analysis

**Intelligence Features:**
- Dangerous SCP detection (FullAWSAccess)
- Access restriction validation

**Estimated Lines**: ~120

#### 4.2 OrganizationPolicyTargetScanner

**Responsibilities:**
- List targets for each policy
- Track policy attachments
- Analyze attachment risks

**Key Data:**
- `policy_targets`: List of policy attachment points

**Estimated Lines**: ~60

#### 4.3 OrganizationStatisticsScanner

**Responsibilities:**
- Aggregate statistics from all scanners
- Calculate average compliance score
- Generate intelligence summary
- Log final compliance report

**Key Data:**
- `statistics`: Aggregated metrics

**Intelligence Features:**
- Total accounts, suspended, unmanaged
- Missing OUs, dangerous SCPs
- Average compliance score
- Final intelligence logging

**Estimated Lines**: ~80

**Special Note**: This scanner will need to access results from other scanners to calculate aggregated statistics. It should be registered last in the composite.

### Phase 5: Testing & Validation

#### 5.1 Unit Tests

Create `tests/unit/test_organizations_composite.py`:

```python
def test_organizations_scanner_registration():
    """Test that all sub-scanners are registered."""

def test_organizations_scanner_aggregation():
    """Test that results are properly aggregated."""

def test_organizations_account_scanner():
    """Test account scanning with intelligence."""

def test_organizations_scp_scanner():
    """Test SCP risk analysis."""

def test_organizations_statistics_scanner():
    """Test statistics aggregation."""
```

#### 5.2 Integration Tests

Create `tests/integration/test_organizations_integration.py` using moto.

#### 5.3 Remove LegacyOrganizationsScanner

Once all tests pass, remove the legacy scanner.

## Special Considerations

### 1. Global Service

Organizations is global - all scanners should:
- Use `us-east-1` region
- Ignore regions parameter
- Add `Region: us-east-1` to all resources

### 2. Error Handling

Preserve special error handling:
- `AWSOrganizationsNotInUseException` - Organizations not enabled
- `AccessDenied` - Not master account
- Graceful degradation

### 3. Intelligence Features

**Critical**: Preserve all intelligence features:
- Compliance scoring (0-100 scale)
- Security issue tracking
- Risk categorization (CRITICAL, HIGH, MEDIUM)
- Emoji-based logging (🔴, ⚠️, ✅)

### 4. Statistics Aggregation

The `OrganizationStatisticsScanner` needs special handling:
- Must run after all other scanners
- Aggregates data from composite results
- Calculates average compliance score
- Generates final intelligence report

**Implementation approach:**
```python
class OrganizationStatisticsScanner(BaseOrganizationsSubScanner):
    def scan_organizations(self) -> Dict[str, Any]:
        # This scanner needs access to composite results
        # Option 1: Pass composite instance
        # Option 2: Re-scan minimal data
        # Option 3: Use shared state

        # For now, use Option 2 (re-scan minimal data)
        client = self.session.client("organizations", region_name="us-east-1")

        # Get counts
        accounts = self._list_with_pagination(...)
        roots = self._list_with_pagination(...)
        scps = self._list_with_pagination(...)

        # Calculate statistics
        statistics = {
            "total_accounts": len(accounts),
            "suspended_accounts": sum(1 for a in accounts if a.get('Status') == 'SUSPENDED'),
            # ... etc
        }

        return {"statistics": statistics}
```

### 5. Compliance Scoring

Maintain consistent scoring:
- Base score: 100
- Suspended account: -50
- Unmanaged account: -30
- Disabled policies: -35
- Dangerous SCP: -45

## Migration Strategy

### Step-by-Step Approach

1. **Create base infrastructure** (Phase 2)
2. **Extract OrganizationInfoScanner** (simplest)
3. **Extract OrganizationAccountScanner** (most complex intelligence)
4. **Test account intelligence features**
5. **Extract remaining scanners** one by one
6. **Extract OrganizationStatisticsScanner** (last)
7. **Verify parity** with integration tests
8. **Remove LegacyOrganizationsScanner**

### Backward Compatibility

- Keep `LegacyOrganizationsScanner` until all components extracted
- Register legacy scanner last in composite
- Gradually comment out extracted logic

## Verification Plan

### Automated Tests

1. **Unit tests**: Verify each sub-scanner independently
2. **Integration tests**: Verify composite scanner with moto
3. **Intelligence tests**: Verify compliance scoring and risk detection
4. **Parity tests**: Compare output before/after refactoring

### Manual Verification

1. Run scanner against real AWS Organizations
2. Compare JSON output structure
3. Verify all intelligence features work
4. Check compliance scores match

## Success Metrics

- **Code Reduction**: From 510 lines to ~70 lines per sub-scanner
- **Test Coverage**: 100% for composite pattern
- **Intelligence Preservation**: All features maintained
- **Maintainability**: Each component < 150 lines

## Timeline Estimate

| Phase | Duration | Cumulative |
|-------|----------|------------|
| Phase 1: Planning | 0.5 days | 0.5 days |
| Phase 2: Infrastructure | 0.5 days | 1 day |
| Phase 3: Core Components (3 scanners) | 1.5 days | 2.5 days |
| Phase 4: Advanced Components (4 scanners) | 1.5 days | 4 days |
| Phase 5: Testing & Cleanup | 0.5 days | 4.5 days |

**Total Estimated Time**: 4.5 days

## Next Steps

1. ✅ Create implementation plan
2. ⏭️ Begin Phase 2: Base Infrastructure
3. ⏭️ Extract OrganizationInfoScanner (simplest first)
4. ⏭️ Extract OrganizationAccountScanner (most complex)
5. ⏭️ Iterate through remaining components

## Risk Assessment

**Low Risk:**
- Proven pattern from EC2 and IAM
- Clear component boundaries
- Comprehensive intelligence features documented

**Medium Risk:**
- Statistics aggregation complexity
- Need to preserve exact compliance scoring
- Error handling for Organizations-specific exceptions

**Mitigation:**
- Extensive testing of intelligence features
- Careful validation of compliance scores
- Preserve all error handling logic

---

## Design Patterns & Anti-Patterns

### ✅ Padrões a Seguir (Baseados em EC2 & IAM)

#### 1. Composite Pattern (CORE)

**Padrão:**
```python
class OrganizationsScanner(CompositeScanner):
    def _register_sub_scanners(self):
        # Register in logical order
        self.register_scanner(OrganizationInfoScanner)
        self.register_scanner(OrganizationAccountScanner)
        # ... others
        # Statistics LAST (needs aggregated data)
        self.register_scanner(OrganizationStatisticsScanner)
```

**Benefícios:**
- Separação clara de responsabilidades
- Fácil adição de novos componentes
- Testabilidade individual

#### 2. Base Scanner com Helpers Reutilizáveis

**Padrão:**
```python
class BaseOrganizationsSubScanner(BaseScannerWithErrorHandling):
    def _list_with_pagination(self, client, method_name, result_key, ...):
        """Reusable pagination helper."""
        # Common logic for all sub-scanners

    def _calculate_compliance_score(self, base_score, issues):
        """Standardized compliance scoring."""
        # Consistent scoring across scanners
```

**Benefícios:**
- DRY (Don't Repeat Yourself)
- Consistência entre scanners
- Manutenção centralizada

#### 3. Intelligence Features Preservadas

**Padrão:**
```python
def scan_organizations(self) -> Dict[str, Any]:
    # ... scanning logic ...

    # Intelligence: Risk detection
    if account.get('Status') == 'SUSPENDED':
        logging.error("🔴 SUSPENDED ACCOUNT: {}".format(account_name))
        security_issues.append('SUSPENDED_ACCOUNT')
        compliance_score -= 50

    # Always include intelligence metadata
    account['SecurityIssues'] = security_issues
    account['ComplianceScore'] = max(0, compliance_score)
    account['Region'] = 'us-east-1'
```

**Benefícios:**
- Valor agregado mantido
- Compliance tracking
- Auditoria facilitada

#### 4. Error Handling Específico do Serviço

**Padrão:**
```python
try:
    # AWS API call
except Exception as e:
    error_str = str(e)

    if "AWSOrganizationsNotInUseException" in error_str:
        logging.warning("Organizations not enabled")
    elif "AccessDenied" in error_str:
        logging.warning("Not master account")
    else:
        logging.error(f"Unexpected error: {e}")

    return []  # Graceful degradation
```

**Benefícios:**
- Mensagens de erro claras
- Degradação graciosa
- Melhor debugging

#### 5. Testes Incrementais

**Padrão:**
```python
# Test each scanner independently
def test_organization_account_scanner():
    scanner = OrganizationAccountScanner(mock_session)
    results = scanner.scan([])

    assert 'accounts' in results
    assert results['accounts'][0]['ComplianceScore'] >= 0
    assert 'SecurityIssues' in results['accounts'][0]

# Test composite aggregation
def test_organizations_scanner_aggregation():
    scanner = OrganizationsScanner(mock_session)
    # Mock sub-scanners
    # Verify aggregation
```

**Benefícios:**
- Detecção precoce de bugs
- Confiança na refatoração
- Documentação viva

#### 6. Backward Compatibility

**Padrão:**
```python
# Keep legacy scanner during migration
from ..organizations_scanner import OrganizationsScanner as LegacyScanner

class OrganizationsScanner(CompositeScanner):
    def _register_sub_scanners(self):
        # New scanners
        self.register_scanner(OrganizationInfoScanner)
        # ...

        # Legacy for remaining functionality (temporary)
        # self.register_scanner(LegacyScanner)  # Remove when complete
```

**Benefícios:**
- Zero breaking changes
- Migração gradual
- Rollback fácil se necessário

---

### ❌ Anti-Padrões a Evitar

#### 1. God Object / Monolithic Scanner

**Anti-Padrão:**
```python
class OrganizationsScanner:
    def scan(self, regions):
        # 500+ lines of mixed responsibilities
        # Accounts + Roots + OUs + SCPs + Statistics all in one method
```

**Por que evitar:**
- Difícil de testar
- Difícil de manter
- Difícil de entender
- Viola Single Responsibility Principle

**Solução:** Use Composite Pattern com sub-scanners especializados

---

#### 2. Duplicação de Código

**Anti-Padrão:**
```python
class OrganizationAccountScanner:
    def scan_organizations(self):
        # Pagination logic duplicated
        all_items = []
        next_token = None
        while True:
            params = {}
            if next_token:
                params['NextToken'] = next_token
            # ... 20 lines of pagination ...

class OrganizationSCPScanner:
    def scan_organizations(self):
        # Same pagination logic duplicated again!
        all_items = []
        next_token = None
        # ...
```

**Por que evitar:**
- Manutenção duplicada
- Bugs duplicados
- Inconsistências

**Solução:** Extrair para `_list_with_pagination` no `BaseOrganizationsSubScanner`

---

#### 3. Hardcoded Values / Magic Numbers

**Anti-Padrão:**
```python
if account.get('Status') == 'SUSPENDED':
    compliance_score -= 50  # Magic number!

if scp_name == 'FullAWSAccess':
    compliance_score -= 45  # Another magic number!
```

**Por que evitar:**
- Difícil de ajustar
- Sem contexto
- Inconsistências

**Solução:**
```python
# Constants at module level
COMPLIANCE_PENALTY_SUSPENDED = 50
COMPLIANCE_PENALTY_DANGEROUS_SCP = 45
COMPLIANCE_BASE_SCORE = 100

class OrganizationAccountScanner:
    def _calculate_compliance(self, account):
        score = COMPLIANCE_BASE_SCORE

        if account.get('Status') == 'SUSPENDED':
            score -= COMPLIANCE_PENALTY_SUSPENDED

        return max(0, score)
```

---

#### 4. Tight Coupling entre Scanners

**Anti-Padrão:**
```python
class OrganizationStatisticsScanner:
    def __init__(self, session, account_scanner, scp_scanner):
        # Tightly coupled to specific scanners
        self.account_scanner = account_scanner
        self.scp_scanner = scp_scanner

    def scan_organizations(self):
        # Directly accessing other scanners
        accounts = self.account_scanner.get_accounts()
        scps = self.scp_scanner.get_scps()
```

**Por que evitar:**
- Dificulta testes
- Cria dependências circulares
- Reduz reusabilidade

**Solução:**
```python
class OrganizationStatisticsScanner:
    def scan_organizations(self):
        # Re-scan minimal data needed for statistics
        # OR use composite results (passed via shared state)
        client = self.session.client('organizations', region_name='us-east-1')

        accounts = self._list_with_pagination(
            client, 'list_accounts', 'Accounts', 'accounts'
        )

        # Calculate statistics from fresh data
        statistics = {
            'total_accounts': len(accounts),
            'suspended': sum(1 for a in accounts if a.get('Status') == 'SUSPENDED')
        }
```

---

#### 5. Ignorar Error Handling

**Anti-Padrão:**
```python
def scan_organizations(self):
    client = self.session.client('organizations')

    # No try-except - will crash on errors
    org = client.describe_organization()
    accounts = client.list_accounts()

    return {'organization_info': org, 'accounts': accounts}
```

**Por que evitar:**
- Scanner quebra completamente em erros
- Sem degradação graciosa
- Dificulta debugging

**Solução:** Sempre usar try-except com mensagens específicas

---

#### 6. Testes Insuficientes

**Anti-Padrão:**
```python
# Only one test
def test_organizations_scanner():
    scanner = OrganizationsScanner(mock_session)
    results = scanner.scan([])
    assert results is not None  # Too generic!
```

**Por que evitar:**
- Não detecta regressões
- Não valida intelligence features
- Falsa sensação de segurança

**Solução:**
```python
# Multiple specific tests
def test_account_suspended_detection():
    # Test suspended account intelligence

def test_compliance_scoring():
    # Test scoring logic

def test_dangerous_scp_detection():
    # Test SCP risk analysis

def test_statistics_aggregation():
    # Test statistics calculation
```

---

#### 7. Perda de Intelligence Features

**Anti-Padrão:**
```python
class OrganizationAccountScanner:
    def scan_organizations(self):
        accounts = self._list_with_pagination(...)

        # Just return raw data - no intelligence!
        return {'accounts': accounts}
```

**Por que evitar:**
- Perde valor agregado
- Não detecta problemas de segurança
- Não ajuda compliance

**Solução:** Sempre preservar e expandir intelligence features

---

#### 8. Inconsistência de Nomenclatura

**Anti-Padrão:**
```python
class OrgAccountScanner:  # Inconsistent prefix
class OrganizationRootScanner:
class OrgsOUScanner:  # Different abbreviation
```

**Por que evitar:**
- Confusão
- Dificulta navegação
- Não profissional

**Solução:** Use prefixo consistente: `Organization*Scanner`

---

## Checklist de Qualidade

Antes de considerar um sub-scanner completo, verificar:

- [ ] ✅ Herda de `BaseOrganizationsSubScanner`
- [ ] ✅ Implementa `scan_organizations()` corretamente
- [ ] ✅ Usa helpers reutilizáveis (`_list_with_pagination`)
- [ ] ✅ Preserva intelligence features originais
- [ ] ✅ Inclui error handling específico
- [ ] ✅ Adiciona `Region: us-east-1` aos recursos
- [ ] ✅ Calcula compliance score quando aplicável
- [ ] ✅ Rastreia security issues
- [ ] ✅ Usa logging com emojis (🔴, ⚠️, ✅)
- [ ] ✅ Tem testes unitários
- [ ] ✅ Tem docstrings claras
- [ ] ✅ Segue convenções de nomenclatura
- [ ] ✅ Não duplica código
- [ ] ✅ Não tem magic numbers
- [ ] ✅ Não tem tight coupling

---

**Status**: Ready to begin implementation
**Recommended Start**: OrganizationInfoScanner (simplest component)
