---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_b72a07_EXTERNAL_RISK_SOURCES_INTEGRATION_PLAN"
original_path: "Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/analyzer/EXTERNAL_RISK_SOURCES_INTEGRATION_PLAN.md"
migration_date: "2026-01-31"
---

# External Risk Sources Integration Plan

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/04_Architecture/01_Application_Layers/03_business_logic/analyzer/EXTERNAL_RISK_SOURCES_INTEGRATION_PLAN.md`*

---

# 🎯 External Risk Sources Integration Plan

> **Fase 4: Threat Intelligence Integration**
> Integração com fontes externas de vulnerabilidades e ameaças

---

## 📋 Sumário Executivo

### Problema

O Analyzer atual usa **regras hardcoded** em `rules_factory.py`. Não há integração com bases de dados de vulnerabilidades externas, limitando a detecção de CVEs conhecidos e ameaças emergentes.

### Solução Proposta

Integrar **6 fontes externas** de risco:

| # | Fonte | Tipo | Prioridade |
|---|-------|------|------------|
| 1 | NVD (NIST) | CVE Database | 🔴 Alta |
| 2 | CISA KEV | Exploited Vulns | 🔴 Alta |
| 3 | AWS Inspector | Cloud Vulns | 🟡 Média |
| 4 | MITRE ATT&CK | Attack Techniques | 🟡 Média |
| 5 | AWS Security Hub | Aggregated Findings | 🟢 Baixa |
| 6 | ExploitDB/Vulners | Exploit Intelligence | 🟢 Baixa |

---

## 🏗️ Arquitetura Proposta

```
┌─────────────────────────────────────────────────────────────────┐
│                 THREAT INTELLIGENCE LAYER                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐  │
│  │   NVD   │ │  CISA   │ │Inspector│ │ ATT&CK  │ │ExploitDB│  │
│  │   API   │ │   KEV   │ │   API   │ │  STIX   │ │   API   │  │
│  └────┬────┘ └────┬────┘ └────┬────┘ └────┬────┘ └────┬────┘  │
│       │           │           │           │           │        │
│       └───────────┴───────────┼───────────┴───────────┘        │
│                               │                                 │
│                               ▼                                 │
│                    ┌─────────────────────┐                     │
│                    │ Threat Intelligence │                     │
│                    │     Aggregator      │                     │
│                    └──────────┬──────────┘                     │
│                               │                                 │
│                               ▼                                 │
│                    ┌─────────────────────┐                     │
│                    │   MongoDB Cache     │                     │
│                    │  (threat_intel_db)  │                     │
│                    └──────────┬──────────┘                     │
│                               │                                 │
└───────────────────────────────┼─────────────────────────────────┘
                                │
                                ▼
                     ┌─────────────────────┐
                     │ Enhanced Risk       │
                     │ Analyzer Engine     │
                     └─────────────────────┘
```

---

## 📦 1. NVD (National Vulnerability Database)

### Visão Geral

API oficial do NIST com **200K+ CVEs** catalogados.

### Especificações

| Aspecto | Detalhes |
|---------|----------|
| **API** | `https://services.nvd.nist.gov/rest/json/cves/2.0` |
| **Auth** | API Key (opcional, aumenta rate limit) |
| **Rate Limit** | 5 req/30s (sem key) → 50 req/30s (com key) |
| **Formato** | JSON (CVE 5.0 schema) |
| **Licença** | Public Domain (grátis) |

### Dados Disponíveis

```json
{
  "cve": {
    "id": "CVE-2024-1234",
    "descriptions": [{"lang": "en", "value": "..."}],
    "metrics": {
      "cvssMetricV31": [{
        "cvssData": {
          "baseScore": 9.8,
          "baseSeverity": "CRITICAL",
          "vectorString": "CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H"
        }
      }]
    },
    "configurations": [{
      "nodes": [{
        "cpeMatch": [{
          "criteria": "cpe:2.3:a:example:product:1.0:*:*:*:*:*:*:*",
          "vulnerable": true
        }]
      }]
    }]
  }
}
```

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/nvd_client.py

class NVDClient:
    BASE_URL = "https://services.nvd.nist.gov/rest/json/cves/2.0"

    async def get_cves_by_keyword(self, keyword: str) -> List[CVE]:
        """Busca CVEs por keyword (ex: 'aws', 'mongodb')."""

    async def get_cves_by_cpe(self, cpe: str) -> List[CVE]:
        """Busca CVEs por CPE (ex: 'cpe:2.3:a:mongodb:*')."""

    async def get_recent_critical_cves(self, days: int = 7) -> List[CVE]:
        """CVEs críticos (CVSS >= 9.0) dos últimos N dias."""
```

### Casos de Uso

| Caso | Descrição |
|------|-----------|
| **AMI Scanning** | Verificar CVEs em packages instalados |
| **Container Images** | Mapear CVEs para imagens ECR |
| **Runtime Detection** | Alertar sobre novas CVEs em software em uso |

---

## 📦 2. CISA KEV (Known Exploited Vulnerabilities)

### Visão Geral

Lista curada de **vulnerabilidades exploradas ativamente** em ataques reais.

### Especificações

| Aspecto | Detalhes |
|---------|----------|
| **API** | `https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json` |
| **Auth** | Nenhuma (público) |
| **Rate Limit** | Ilimitado |
| **Formato** | JSON |
| **Licença** | Public Domain |
| **Atualização** | Diária |

### Dados Disponíveis

```json
{
  "vulnerabilities": [{
    "cveID": "CVE-2024-5678",
    "vendorProject": "Apache",
    "product": "Log4j",
    "vulnerabilityName": "Log4Shell",
    "dateAdded": "2024-01-15",
    "shortDescription": "...",
    "requiredAction": "Apply update or mitigate",
    "dueDate": "2024-02-15",
    "knownRansomwareCampaignUse": "Known"
  }]
}
```

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/cisa_kev_client.py

class CISAKEVClient:
    KEV_URL = "https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json"

    async def get_all_kev(self) -> List[KEVEntry]:
        """Retorna todas as vulnerabilidades conhecidas exploradas."""

    async def is_actively_exploited(self, cve_id: str) -> bool:
        """Verifica se um CVE está na lista KEV."""

    async def get_kev_with_ransomware(self) -> List[KEVEntry]:
        """CVEs usados em campanhas de ransomware."""
```

### Prioridade de Remediação

| KEV Status | Prioridade |
|------------|------------|
| Na lista KEV | 🔴 **CRÍTICA** - Remediar imediatamente |
| KEV + Ransomware | 🔴🔴 **EMERGÊNCIA** - Desconectar se necessário |
| Não na KEV | Seguir CVSS score |

---

## 📦 3. AWS Inspector

### Visão Geral

Serviço AWS que detecta vulnerabilidades em **EC2, Lambda e ECR**.

### Especificações

| Aspecto | Detalhes |
|---------|----------|
| **API** | AWS SDK (boto3) |
| **Auth** | IAM Role |
| **Custo** | ~$0.01/instância/mês + $0.09/imagem |
| **Cobertura** | EC2, Lambda, ECR |

### Dados Disponíveis

```json
{
  "findings": [{
    "awsAccountId": "123456789012",
    "findingArn": "arn:aws:inspector2:...",
    "severity": "CRITICAL",
    "title": "CVE-2024-1234 - Package vulnerability",
    "type": "PACKAGE_VULNERABILITY",
    "packageVulnerabilityDetails": {
      "cvss": [{"baseScore": 9.8, "version": "3.1"}],
      "vulnerablePackages": [{
        "name": "openssl",
        "version": "1.1.1k",
        "fixedInVersion": "1.1.1l"
      }]
    },
    "resources": [{
      "id": "i-0123456789abcdef0",
      "type": "AWS_EC2_INSTANCE"
    }]
  }]
}
```

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/aws_inspector_client.py

class AWSInspectorClient:
    def __init__(self, session: boto3.Session):
        self.client = session.client('inspector2')

    async def get_findings_by_severity(
        self, severity: str = "CRITICAL"
    ) -> List[InspectorFinding]:
        """Busca findings por severity."""

    async def get_findings_by_resource(
        self, resource_id: str
    ) -> List[InspectorFinding]:
        """Busca findings para um recurso específico."""

    async def enrich_with_cve_details(
        self, finding: InspectorFinding
    ) -> EnrichedFinding:
        """Enriquece finding com dados NVD/KEV."""
```

---

## 📦 4. MITRE ATT&CK

### Visão Geral

Framework de **técnicas e táticas de ataque** usadas por adversários.

### Especificações

| Aspecto | Detalhes |
|---------|----------|
| **Formato** | STIX 2.1 (JSON) |
| **Download** | `https://github.com/mitre/cti` |
| **Licença** | Apache 2.0 |
| **Matrizes** | Enterprise, Cloud, ICS, Mobile |

### Mapeamento AWS → ATT&CK

| Técnica ATT&CK | ID | Detecção Guardian |
|----------------|----|--------------------|
| Valid Accounts | T1078 | IAM com MFA desabilitado |
| Cloud Service Discovery | T1526 | Describe* calls excessivos |
| Data from Cloud Storage | T1530 | S3 bucket público |
| Resource Hijacking | T1496 | Crypto mining em EC2 |
| Exfiltration Over Web Service | T1567 | Tráfego S3 anômalo |

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/mitre_attack_client.py

class MITREAttackClient:
    STIX_URL = "https://raw.githubusercontent.com/mitre/cti/master/enterprise-attack/enterprise-attack.json"

    async def get_techniques_for_cloud(self) -> List[Technique]:
        """Técnicas ATT&CK para Cloud (AWS, Azure, GCP)."""

    async def map_finding_to_technique(
        self, finding: Finding
    ) -> Optional[Technique]:
        """Mapeia um finding para técnica ATT&CK."""

    async def get_mitigations_for_technique(
        self, technique_id: str
    ) -> List[Mitigation]:
        """Retorna mitigações recomendadas."""
```

---

## 📦 5. AWS Security Hub

### Visão Geral

Agregador de findings de múltiplos serviços AWS.

### Fontes Agregadas

| Fonte | Tipo |
|-------|------|
| AWS Config | Configuration compliance |
| GuardDuty | Threat detection |
| Inspector | Vulnerability scanning |
| IAM Access Analyzer | Access analysis |
| Macie | Data discovery |
| Firewall Manager | Network security |

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/security_hub_client.py

class SecurityHubClient:
    async def get_aggregated_findings(
        self,
        severity: str = "CRITICAL",
        status: str = "ACTIVE"
    ) -> List[SecurityHubFinding]:
        """Busca findings agregados de todos os serviços."""

    async def correlate_with_guardian_findings(
        self,
        guardian_findings: List[Finding]
    ) -> List[CorrelatedFinding]:
        """Correlaciona findings Guardian com Security Hub."""
```

---

## 📦 6. ExploitDB / Vulners

### Visão Geral

Bases de dados de **exploits públicos**.

### Especificações

| Fonte | API | Tipo |
|-------|-----|------|
| **ExploitDB** | `https://exploit-db.com/api` | Exploits (Metasploit, PoC) |
| **Vulners** | `https://vulners.com/api/v3` | Aggregated vulnerabilities |
| **PacketStorm** | RSS Feed | Security tools/exploits |

### Dados Disponíveis

```json
{
  "cve": "CVE-2024-1234",
  "exploits": [{
    "id": "EDB-12345",
    "type": "metasploit",
    "verified": true,
    "platform": "linux",
    "created": "2024-01-20"
  }],
  "exploit_count": 3,
  "weaponized": true
}
```

### Implementação Proposta

```python
# src/guardian_agent/threat_intel/exploit_intel_client.py

class ExploitIntelClient:
    async def has_public_exploit(self, cve_id: str) -> bool:
        """Verifica se existe exploit público para um CVE."""

    async def get_exploit_details(
        self, cve_id: str
    ) -> List[ExploitInfo]:
        """Retorna detalhes dos exploits disponíveis."""

    async def get_weaponized_cves(self) -> List[str]:
        """CVEs com exploits weaponizados (Metasploit, etc.)."""
```

---

## 🔄 Threat Intelligence Aggregator

### Arquitetura do Agregador

```python
# src/guardian_agent/threat_intel/aggregator.py

class ThreatIntelAggregator:
    def __init__(self):
        self.nvd = NVDClient()
        self.cisa = CISAKEVClient()
        self.inspector = AWSInspectorClient()
        self.attack = MITREAttackClient()
        self.security_hub = SecurityHubClient()
        self.exploit = ExploitIntelClient()
        self.cache = MongoDBCache("threat_intel_db")

    async def enrich_finding(
        self, finding: Finding
    ) -> EnrichedFinding:
        """Enriquece um finding com inteligência de ameaças."""

        enriched = EnrichedFinding(finding)

        # 1. Buscar CVE details
        if cve_id := finding.cve_id:
            enriched.nvd_data = await self.nvd.get_cve(cve_id)
            enriched.is_exploited = await self.cisa.is_actively_exploited(cve_id)
            enriched.has_exploit = await self.exploit.has_public_exploit(cve_id)

        # 2. Mapear para ATT&CK
        enriched.attack_technique = await self.attack.map_finding_to_technique(finding)

        # 3. Calcular risk score enriquecido
        enriched.enhanced_risk_score = self._calculate_enhanced_risk(enriched)

        return enriched

    def _calculate_enhanced_risk(
        self, enriched: EnrichedFinding
    ) -> float:
        """Calcula risk score considerando todas as fontes."""

        base_score = enriched.nvd_data.cvss_score if enriched.nvd_data else 5.0

        # Multiplicadores
        if enriched.is_exploited:  # Na lista CISA KEV
            base_score *= 1.5
        if enriched.has_exploit:   # Exploit público existe
            base_score *= 1.3
        if enriched.attack_technique:  # Mapeado para ATT&CK
            base_score *= 1.1

        return min(base_score, 10.0)  # Cap at 10
```

---

## 💾 MongoDB Cache Schema

```javascript
// Collection: threat_intel.cves
{
  "_id": "CVE-2024-1234",
  "nvd": {
    "description": "...",
    "cvss_v3": 9.8,
    "vector": "CVSS:3.1/...",
    "cpe": ["cpe:2.3:a:..."],
    "last_modified": ISODate("2024-01-20")
  },
  "cisa_kev": {
    "in_kev": true,
    "date_added": ISODate("2024-01-15"),
    "due_date": ISODate("2024-02-15"),
    "ransomware": true
  },
  "exploits": [{
    "source": "exploitdb",
    "id": "EDB-12345",
    "verified": true
  }],
  "attack_techniques": ["T1078", "T1530"],
  "enhanced_risk_score": 10.0,
  "cached_at": ISODate("2024-01-20"),
  "ttl_hours": 24
}
```

---

## 📅 Roadmap de Implementação

### Fase 1: Foundations (2 semanas)

- [ ] Criar módulo `threat_intel/`
- [ ] Implementar NVD Client
- [ ] Implementar CISA KEV Client
- [ ] Setup MongoDB cache schema
- [ ] Testes unitários

### Fase 2: AWS Integration (2 semanas)

- [ ] Implementar AWS Inspector Client
- [ ] Implementar Security Hub Client
- [ ] Integrar com Scanner existente
- [ ] Testes de integração

### Fase 3: ATT&CK Mapping (1 semana)

- [ ] Implementar MITRE ATT&CK Client
- [ ] Criar mapeamentos finding → technique
- [ ] Adicionar mitigações recomendadas

### Fase 4: Exploit Intelligence (1 semana)

- [ ] Implementar ExploitDB Client
- [ ] Implementar Vulners Client
- [ ] Adicionar indicador "weaponized"

### Fase 5: Aggregator & UI (2 semanas)

- [ ] Implementar ThreatIntelAggregator
- [ ] Calcular enhanced risk scores
- [ ] Adicionar ao dashboard web
- [ ] Alertas para CVEs críticos

---

## 📊 Impacto Esperado

| Métrica | Antes | Depois |
|---------|-------|--------|
| Fontes de risco | 1 (hardcoded) | 6+ (externas) |
| CVEs detectados | 0 | 200K+ |
| Tempo médio detecção | N/A | < 24h |
| Priorização | CVSS básico | CVSS + KEV + Exploits |
| Mapeamento ATT&CK | ❌ | ✅ |

---

## 🔗 Referências

| Fonte | URL |
|-------|-----|
| NVD API | <https://nvd.nist.gov/developers> |
| CISA KEV | <https://www.cisa.gov/known-exploited-vulnerabilities-catalog> |
| AWS Inspector | <https://docs.aws.amazon.com/inspector/> |
| MITRE ATT&CK | <https://attack.mitre.org/> |
| ExploitDB | <https://www.exploit-db.com/> |
| Vulners | <https://vulners.com/docs> |

---

*Criado: 2026-01-02 | Release 06*
