---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_744e27_DEPLOYMENT_GUIDE_v4"
original_path: "Project_Documentations/09_Guides/DEPLOYMENT_GUIDE_v4.md"
migration_date: "2026-01-31"
---

# Deployment Guide V4

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/DEPLOYMENT_GUIDE_v4.md`*

---

# 🚀 Deployment Guide: Guardian-CLI v4.0 Sovereign
>
> **Warning:** This deployment initiates **Real Infrastructure** billing. Ensure your wallet is prepared.

---

## 1. Prerequisites (The Keys)

Before initiating the Sovereign Mesh, ensure you possess:

1. **AWS Credentials**: `~/.aws/credentials` with permissions for EC2 and VPC.
2. **GCP Credentials**: `guardian-service-account.json` with Compute Engine Admin.
3. **Terraform**: v1.5+ installed.
4. **Go**: v1.21+ (for local CLI tools).

---

## 2. Infrastructure Activation (The Foundation)

This step creates the physical servers (Sentinel Alpha & Beta) and establishes the encrypted mesh.

### Step 2.1: Amazon Sentinel (Alpha)

```bash
cd src/guardian_agent_enterprise/infra
terraform init
terraform apply -target=aws_instance.sentinel_alpha
```

> **Output:** Note the `public_ip` of the AWS Node.

### Step 2.2: Google Sentinel (Beta)

```bash
export GOOGLE_APPLICATION_CREDENTIALS="path/to/key.json"
terraform apply -target=google_compute_instance.sentinel_beta
```

> **Output:** Note the `public_ip` of the GCP Node.

---

## 3. Agent Awakening (The Organism)

The `bootstrap.sh` script runs automatically on boot, but you can verify the compilation process.

**SSH into Sentinel Alpha:**

```bash
ssh -i guardian-genesis-key.pem ubuntu@<AWS_IP>
```

**Check Vital Signs:**

```bash
# Verify C++ Agent Compilation
ls -l /usr/local/bin/guardian-agent

# Check Oracle Model Download
ls -lh /opt/llama_cpp/models/guardian-v4.gguf

# View Sentinel Logs
journalctl -u guardian-sentinel -f
```

---

## 4. The First Pulse (Verification)

Once both nodes are green, send the first "Stealth Pulse" from your local machine.

```bash
# Build the CLI
cd src/guardian_cli_go
go build -o guardian

# Split the Genesis Key (The Ritual)
./guardian key split --shards 3 --threshold 2 --secret "INIT_SEQUENCE_ALPHA_99"
```

---

## 5. Emergency Override (Kill Switch)

If the system compromises national security:

```bash
terraform destroy -auto-approve
```

> "The mesh is waiting for your command."
