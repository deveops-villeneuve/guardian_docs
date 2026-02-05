---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_06fd2c_00_CLI_REFERENCE"
original_path: "Project_Documentations/15_Knowledge/NotebookLM/00_CLI_REFERENCE.md"
migration_date: "2026-01-31"
---

# 00 Cli Reference

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/15_Knowledge/NotebookLM/00_CLI_REFERENCE.md`*

---

# Guardian CLI Reference

## Python CLI (guardian)

### Scanning
```bash
guardian scan --cloud aws --region us-east-1
guardian scan --severity HIGH --compliance cis
guardian scan --service ec2,s3,iam
```

### Analysis
```bash
guardian analyze --findings ./findings.json
guardian drift --baseline ./baseline.json
```

### Remediation
```bash
guardian architect --service ec2 --finding-id F-001
guardian remediate --plan ./plan.tf --apply
```

---

## Go CLI (guardian-cli)

### Identity & Sovereignty
```bash
guardian verify-dna                    # Audit hardware binding
guardian verify-dna --strict           # Lockdown on mismatch
guardian seal                          # Create sovereignty seal
guardian seal --final                  # Final succession seal
```

### Hardware Migration
```bash
guardian suture --seed-path <path>     # Migrate to new hardware
guardian cloud-suture --provider aws   # Update cloud resources
guardian purge --target-dna <hash>     # Invalidate old hardware
```

### Emergency
```bash
guardian break-glass --reason "text"   # Suspend protections
```

### IAM Governance (GCP)
```bash
guardian iam scan --project <id>       # Scan IAM bindings
guardian iam analyze                   # Detect privilege escalation
guardian iam recommend                 # Least privilege suggestions
```

---

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 1 | General error |
| 2 | Invalid arguments |
| 3 | Authentication failed |
| 4 | DNA mismatch |
| 5 | Break-glass active |
