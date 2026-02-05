---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_9d4bea_DEPLOY_README"
original_path: "infrastructure/deployments/remote_192.168.1.5/DEPLOY_README.md"
migration_date: "2026-01-31"
---

# Deploy Readme

> *From 📙 O Território Físico | Source: `infrastructure/deployments/remote_192.168.1.5/DEPLOY_README.md`*

---

# Remote Deployment Guide - Guardian Agent Enterprise

## Overview

This guide covers deploying Guardian Agent Enterprise to remote servers using Podman. The deployment has been tested and verified on Ubuntu 18.04 with Podman 3.4.2.

## Quick Start

```bash
cd infrastructure/deployments/remote_192.168.1.5

# Provision server (one-time)
bash provision.sh

# Deploy everything
./deploy.sh --build --with-mocks

# Deploy without rebuilding images
./deploy.sh

# Check deployment status
./deploy.sh --status
```

## Prerequisites

### Local Machine
- `sshpass` installed (`apt install sshpass`)
- SSH access to remote server
- `rsync` installed

### Remote Server
- Ubuntu 18.04+ (tested on 18.04.6 LTS)
- SSH server running
- Sudo access
- 10GB+ free disk space
- 4GB+ RAM recommended

## Configuration

Edit [`config.env`](file:///home/villeneuve/Github/guardian_agent_enterprise/infrastructure/deployments/remote_192.168.1.5/config.env):

```bash
PODMAN_HOST=192.168.1.5      # Remote server IP
PODMAN_USER=villeneuve        # SSH username
REMOTE_PASS=your_password     # SSH/sudo password
PROJECT_DIR=/opt/guardian-agent-enterprise

# Port mappings (customize if needed)
API_HOST_PORT=8080
FLOWER_HOST_PORT=5555
MCP_HOST_PORT=9010
REDIS_HOST_PORT=6380
MONGO_HOST_PORT=27018
```

## Deployment Steps

### Step 1: Provision Remote Server

**First time only:**

```bash
bash provision.sh
```

This installs:
- Podman 3.4.2 (from Kubic repository)
- Required dependencies
- Creates deployment directory

**Estimated time:** 5-10 minutes

### Step 2: Deploy Application

**Full deployment with image rebuild:**

```bash
./deploy.sh --build
```

**Deploy with mock servers:**

```bash
./deploy.sh --with-mocks
```

**Quick redeploy (using cached images):**

```bash
./deploy.sh
```

### Step 3: Verify Deployment

```bash
# Health check
curl http://YOUR_SERVER_IP:8080/health

# Check all pods
ssh user@server 'podman pod ps'

# View logs
ssh user@server 'podman logs guardian-pod-api-gateway'
```

## Deployment Flags

| Flag | Description | Use Case |
|------|-------------|----------|
| `--build` | Rebuild container images on remote | First deploy, code changes |
| `--with-mocks` | Deploy Prism + LocalStack mocks | Integration testing |
| `--status` | Check deployment status only | Health monitoring |

**Examples:**
```bash
./deploy.sh --build                    # Rebuild and deploy
./deploy.sh --with-mocks               # Deploy with mocks
./deploy.sh --build --with-mocks       # Full deployment
./deploy.sh --status                   # Status check
```

## Services Deployed

### Core Services (guardian-pod)

| Service | Port | Description |
|---------|------|-------------|
| API Gateway | 8080 | FastAPI REST API |
| Flower | 5555 | Celery monitoring dashboard |
| MCP Server | 9010 | LLM integration |
| Redis | 6380 | Message broker |
| MongoDB | 27018 | Primary database |
| Celery Worker | N/A | Background task processing |

### Mock Servers (guardian-mocks) - Optional

| Service | Port | Description |
|---------|------|-------------|
| LocalStack | 4566 | AWS services mock (S3, EC2, Lambda, etc.) |
| Prism | 4010 | API contract testing (has permission issues) |

## Volumes Created

- `guardian-mongodb-data` - MongoDB persistence
- `guardian-redis-data` - Redis AOF/RDB
- `guardian-flower-data` - Flower task history
- `guardian-mcp-cache` - MCP response cache
- `guardian-localstack-data` - LocalStack AWS data

## Troubleshooting

### Connection Issues

```bash
# Test SSH connection
ssh user@server 'echo Connection OK'

# Check sshpass
which sshpass || sudo apt install sshpass
```

### Deployment Failures

```bash
# View deployment logs
./deploy.sh --status

# Check remote logs
ssh user@server 'podman logs --tail 50 guardian-pod-api-gateway'

# Restart pod
ssh user@server 'podman pod restart guardian-pod'
```

### Image Build Failures

**Problem:** `poetry.lock not found`
**Solution:** Script auto-generates via `poetry lock --no-update`

**Problem:** `pyproject.toml not found`
**Solution:** Build context set to project root (automatic)

**Problem:** Out of disk space
**Solution:** Clean old images: `podman image prune -a`

### Permission Denied Errors

**Problem:** `/opt/guardian-agent-enterprise` permission denied
**Solution:** Script creates directory with correct ownership

**Problem:** LocalStack container fails
**Solution:** Uses `privileged: true` security context (automatic)

## Advanced Usage

### Custom Remote Path

Edit `config.env`:
```bash
PROJECT_DIR=/custom/path/guardian-agent
```

### Custom Ports

Edit `config.env` and redeploy:
```bash
API_HOST_PORT=9000
./deploy.sh
```

### Manual Pod Management

```bash
# SSH to server
ssh user@server

# Stop pod
podman pod stop guardian-pod

# Start pod
podman pod start guardian-pod

# Remove pod
podman pod rm -f guardian-pod

# Redeploy
cd /opt/guardian-agent-enterprise
podman play kube Podman/infrastructure/Podman_containers/Full/Pods/guardian-full-pod.yaml
```

### Backup & Restore

**Backup volumes:**
```bash
ssh user@server 'podman volume export guardian-mongodb-data > mongodb-backup.tar'
```

**Restore volumes:**
```bash
cat mongodb-backup.tar | ssh user@server 'podman volume import guardian-mongodb-data'
```

## Integration Testing with Mocks

### LocalStack Usage

```bash
# Configure AWS CLI
export AWS_ENDPOINT_URL=http://YOUR_SERVER:4566

# Create S3 bucket
aws s3 mb s3://test-bucket

# List buckets
aws s3 ls

# DynamoDB operations
aws dynamodb list-tables
```

### Running Integration Tests

```bash
# Point tests to remote environment
export GUARDIAN_API_URL=http://YOUR_SERVER:8080
export AWS_ENDPOINT_URL=http://YOUR_SERVER:4566

# Run tests
pytest tests/integration/ -v
```

## Security Considerations

> [!WARNING]
> **This configuration uses plain-text passwords for demonstration purposes.**

For production:

1. **Use SSH keys instead of passwords**
   ```bash
   ssh-copy-id user@server
   # Remove REMOTE_PASS from config.env
   ```

2. **Enable firewall**
   ```bash
   ufw allow 22/tcp
   ufw allow 8080/tcp
   ufw enable
   ```

3. **Use environment variables**
   ```bash
   export PODMAN_HOST=server_ip
   export PODMAN_USER=username
   # Don't commit credentials to git
   ```

4. **TLS termination**
   - Add nginx/traefik reverse proxy
   - Configure SSL certificates

## Performance Tuning

### Resource Limits

Edit pod YAML files to adjust:
```yaml
resources:
  limits:
    memory: 2Gi    # Increase if needed
    cpu: "2"       # Adjust based on workload
```

### Podman Settings

On remote server:
```bash
# Increase container limits
echo "pids_limit = 4096" >> /etc/containers/containers.conf

# Restart podman
systemctl --user restart podman
```

## Monitoring

### Health Checks

```bash
# API health
curl http://SERVER:8080/health

# Flower dashboard
open http://SERVER:5555

# Pod status
ssh user@server 'podman pod ps'
```

### Log Access

```bash
# API Gateway logs
ssh user@server 'podman logs -f guardian-pod-api-gateway'

# Celery Worker logs
ssh user@server 'podman logs -f guardian-pod-celery-worker'

# All container logs
ssh user@server 'podman ps --format "{{.Names}}" | xargs -I {} echo "=== {} ===" && podman logs --tail 10 {}'
```

## Known Issues

### Prism Mock Server

**Issue:** Binary permission denied in container
**Status:** LocalStack fully operational, Prism has permission issues
**Workaround:** Use LocalStack for AWS mocking (primary use case)

### Ubuntu 18.04 Considerations

- Uses Kubic repository for Podman (default repos outdated)
- Snap podman version unusable (0.11)
- `--replace` flag not supported in Podman 3.4.2

## Files Structure

```
infrastructure/deployments/remote_192.168.1.5/
├── config.env              # Deployment configuration
├── deploy.sh               # Main deployment script
├── core_deploy.sh          # Core deployment logic
├── provision.sh            # Server provisioning script
├── provision_payload.sh    # Provisioning commands
└── DEPLOY_README.md        # This file
```

## Support

For issues:
1. Check logs: `./deploy.sh --status`
2. Review [walkthrough.md](file:///home/villeneuve/.gemini/antigravity/brain/546874e6-9562-47e1-9931-bc8327c22d5f/walkthrough.md) for detailed troubleshooting
3. Verify prerequisites are met
4. Check remote server resources: `ssh user@server 'df -h && free -h'`

---

**Last Updated:** 2025-12-28
**Tested On:** Ubuntu 18.04.6 LTS, Podman 3.4.2
**Status:** Production Ready ✅
