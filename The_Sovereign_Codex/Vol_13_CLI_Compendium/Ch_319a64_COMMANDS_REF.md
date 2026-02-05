---
codex: Guardian Agent Enterprise
volume: "Vol_13_CLI_Compendium"
volume_title: "Compêndio CLI"
chapter_id: "Ch_319a64_COMMANDS_REF"
original_path: "Project_Documentations/18_Guardian_CLI/COMMANDS_REF.md"
migration_date: "2026-01-31"
---

# Commands Ref

> *From 💻 Compêndio CLI | Source: `Project_Documentations/18_Guardian_CLI/COMMANDS_REF.md`*

---

# Guardian CLI - Command Reference

## Global Options

- `--account <ID>`: AWS Account ID (Required for most scans).
- `--region <REGION>`: AWS Region (default: `us-east-1`).
- `--profile <NAME>`: AWS CLI Profile.
- `--output <FORMAT>`: Output format (text, json, table).

---

## 🛡️ Core Security (Horus)

### Scanning

- `guardian-cli scan --account <ID> --category <CAT>`
- `guardian-cli scan --all`

### Reports

- `guardian-cli report compliance --framework cis --account <ID>`
- `guardian-cli report summary`

### Interactive Mode

- `guardian-cli tui`: Starts the Terminal User Interface.
- `guardian-cli tui boot`: Starts with the cinematic boot sequence.

---

## 📒 Business Context Core (Ledger)

### Management

- `guardian-cli ledger init`: Initialize Ledger collections.
- `guardian-cli ledger list-apps`: List registered Business Applications.
- `guardian-cli ledger set-value <APP_ID> --revenue <AMOUNT>`: Assign financial value.

### Prediction

- `guardian-cli ledger report`: detailed report of Revenue at Risk.

---

## ☁️ IDM & Provisioning (Osiris)

> **Note:** These commands require **Pro** (Read) or **Enterprise** (Write) tiers.

### IAM Management (`iam`)

#### Users & Keys

- `guardian-cli iam list-users`: List all IAM users.
- `guardian-cli iam get-user --user <NAME>`: Get details.
- `guardian-cli iam create-user --user <NAME>`: Provision new service account.
- `guardian-cli iam delete-user --user <NAME>`: Remove user.
- `guardian-cli iam create-key --user <NAME>`: Rotate/Add access key.

#### Roles & Policies

- `guardian-cli iam list-roles`: List IAM roles.
- `guardian-cli iam create-role --name <NAME> --trust <JSON>`: Create role.
- `guardian-cli iam list-policies --scope AWS`: List AWS managed policies.
- `guardian-cli iam create-policy --name <NAME> --doc <JSON>`: Create custom policy.

---

## 🏗️ Infrastructure Skills

### S3 Data Sovereignty (`s3`)

- `guardian-cli s3 list`: List buckets.
- `guardian-cli s3 create-secure --name <NAME>`: Create bucket with:
  - Enforced Encryption (AES256)
  - Public Access Blocked (All 4 settings)
- `guardian-cli s3 remediate-public --bucket <NAME>`: Emergency lockdown of a public bucket.

### EC2 Network Fortress (`ec2`)

#### Forensics & Security

- `guardian-cli ec2 quarantine --instance <ID>`:
  - Creates a new "Forensics" Security Group.
  - Revokes all Egress (Allow Outbound = None).
  - Replaces instance SGs with the Quarantine SG.
- `guardian-cli ec2 authorize-ip --sg <ID> --port <PORT> --cidr <IP>`: Quick whitelist.
- `guardian-cli ec2 revoke-ip --sg <ID> --port <PORT> --cidr <IP>`: Quick block.

#### Operations Management

- `guardian-cli ec2 instances`: Detailed list of VMs (State, Public IP, Type).
- `guardian-cli ec2 ebs`: List Volumes (Size, Type) and Snapshots (Encryption Status).
- `guardian-cli ec2 elb`: List Load Balancers (Scheme: Internal vs Internet-Facing).
- `guardian-cli ec2 asg`: List Auto Scaling Groups (Min/Max/Desired).

### Network Topology & Forensics (`vpc`, `dns`, `tgw`, `vpn`)

#### VPC Toolkit

- `guardian-cli vpc list`: List VPCs.
- `guardian-cli vpc subnets --vpc <ID>`: List Subnets.
- `guardian-cli vpc hierarchy` (Ent): Visual Tree Map (DNS -> VPC -> Subnets).
- `guardian-cli vpc nacl --subnet <ID>` (Ent): Inspect Network Access Control Lists (Inbound Rules).

#### Connectivity

- `guardian-cli dns zones`: List Route53 Hosted Zones.
- `guardian-cli tgw list` (Ent): List Transit Gateways.
- `guardian-cli tgw routes --tgw <ID>` (Ent): Dump TGW Route Table.

### Container Forensics (`ecs`, `ecr`)

#### Amazon ECS (Orchestration)

- `guardian-cli ecs clusters`: List Clusters (Active Services, Running Tasks).
- `guardian-cli ecs services --cluster <NAME>`: List Services (Desired/Running counts, Launch Type).

#### Amazon ECR (Registry)

- `guardian-cli ecr list`: List Repositories and Scan Settings.
- `guardian-cli ecr vulns --repo <NAME> --tag <TAG>` (Pro): Report Image Vulnerabilities (CVEs).

### Remote Access (`vpn`)

- `guardian-cli vpn list`: List Site-to-Site VPN Connections. & Tunnels.

### RDS Database Guardian (`rds`)

- `guardian-cli rds snapshot --db <ID>`: Trigger immediate manual snapshot.

---

## 🚑 Remediation Engine (Isis)

## The `fix` Command

Automated correction of findings detected by Horus.

- `guardian-cli fix --finding <FINDING_ID> --resource <RESOURCE_ID>`

### Supported Fixes

- `s3-public-bucket` -> **Action:** Block Public Access.
- `ec2-compromised` -> **Action:** Quarantine Instance.
- `ec2-open-ssh` -> **Action:** Revoke 0.0.0.0/0 on Port 22.

---
Guardian Agent Enterprise v2.0.0
