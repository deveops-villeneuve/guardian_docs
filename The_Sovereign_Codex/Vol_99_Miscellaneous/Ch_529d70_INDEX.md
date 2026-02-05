---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_529d70_INDEX"
original_path: "Project_Documentations/02_Source_Code_Management/guardian_agent/threat_intel/INDEX.md"
migration_date: "2026-01-31"
---

# Index

> *From 📁 Miscellaneous | Source: `Project_Documentations/02_Source_Code_Management/guardian_agent/threat_intel/INDEX.md`*

---

# 📂 Threat Intel

> Location: `01_Source/guardian_agent/threat_intel`

## 📁 Subdirectories

- [caching](./caching/)
- [security_hub](./security_hub/)

## 📄 Key Files

| File | Description |
|------|-------------|
| `cisa_kev_client.py` | Async CISA KEV catalog client (HTTPX) |
| `kev_mongo_store.py` | MongoDB persistence for CISA KEV (Sprint 45) |
| `sync_kev.py` | CLI: `python -m guardian_agent.threat_intel.sync_kev` |
| `mitre_attack_client.py` | MITRE ATT&CK integration |
| `aggregator.py` | Threat intel aggregation service |
| `models.py` | CVE, KEVEntry, ThreatLevel models |

## 🗄️ MongoDB Collections

| Collection | Database | Entries | Source |
|------------|----------|---------|--------|
| `cisa_kev` | `threat_intel` | 1501 | cisa.gov |

## 🔗 External Sources

- [CISA KEV Catalog](https://www.cisa.gov/known-exploited-vulnerabilities-catalog)
- [MITRE ATT&CK](https://attack.mitre.org/)
- [NVD](https://nvd.nist.gov/)
