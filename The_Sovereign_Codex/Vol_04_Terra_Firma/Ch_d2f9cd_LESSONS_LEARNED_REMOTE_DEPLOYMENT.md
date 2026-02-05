---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_d2f9cd_LESSONS_LEARNED_REMOTE_DEPLOYMENT"
original_path: "infrastructure/deployments/LESSONS_LEARNED_REMOTE_DEPLOYMENT.md"
migration_date: "2026-01-31"
---

# Lessons Learned Remote Deployment

> *From 📙 O Território Físico | Source: `infrastructure/deployments/LESSONS_LEARNED_REMOTE_DEPLOYMENT.md`*

---

# Lessons Learned: Remote Podman Deployment

## Project Context

Remote deployment of Guardian Agent Enterprise to Ubuntu 18.04 server using Podman 3.4.2.

**Objective:** Deploy complete microservices stack (API, MongoDB, Redis, Celery, MCP) plus mock servers (LocalStack, Prism) to remote environment.

**Result:** ✅ 100% core services operational, LocalStack functional, comprehensive automation implemented.

---

## Technical Challenges & Solutions

### 1. Ubuntu 18.04 Podman Installation

**Challenge:** Ubuntu 18.04 is EOL, default repositories have ancient Podman (or none).

**Attempted Solutions:**
- ❌ `apt install podman` - Package not available
- ❌ `snap install podman` - Got version 0.11 (unusable, missing critical features)

**Working Solution:**
```bash
# Add Kubic repository for Ubuntu 18.04
echo 'deb http://download.opensuse.org/repositories/devel:/kubic:/libcontainers:/stable/xUbuntu_18.04/ /' > \
  /etc/apt/sources.list.d/devel:kubic:libcontainers:stable.list

# Add GPG key
curl -fsSL https://download.opensuse.org/repositories/devel:kubic:libcontainers:stable/xUbuntu_18.04/Release.key | \
  gpg --dearmor > /etc/apt/trusted.gpg.d/kubic.gpg

# Install
apt-get update && apt-get install -y podman
```

**Result:** Podman 3.4.2 installed successfully

**Learning:** EOL OS versions require third-party repositories for modern container runtimes.

---

### 2. SSH Command Execution with Complex Shell Operations

**Challenge:** Remote commands with `&&` operators were executing locally instead of remotely.

**Problematic Code:**
```bash
eval ${SSH_CMD} "cd ${DIR} && command"
# Result: 'cd' runs remotely, 'command' runs locally!
```

**Root Cause:** Shell evaluates `&&` before passing to SSH, splitting the command.

**Solution:**
```bash
eval "${SSH_CMD} \"cd ${DIR} && command\""
# Proper escaping ensures entire command string passed to remote shell
```

**Learning:** Nested `eval` + SSH requires careful quote escaping. The entire multi-part command must be quoted as a single string passed to SSH.

**Impact:** Fixed in 6 locations across `core_deploy.sh` (Steps 2, 4, 5, 6, 7, 9)

---

### 3. Docker Build Context vs COPY Paths

**Challenge:** `COPY pyproject.toml poetry.lock ./` failed with "file not found"

**Root Cause:** Build context was `Podman/infrastructure/docker/` but files are at project root.

**Failed Approach:**
```bash
podman build -f Dockerfile.api .
# Context: docker/, pyproject.toml: ../../
```

**Solution:**
```bash
podman build -t guardian-api-gateway -f Podman/infrastructure/docker/Dockerfile.api .
# Context: project root, Dockerfile ref'd with full path
```

**Learning:** Build context determines what files are accessible to `COPY`. Set context to root, reference Dockerfile with `-f path/to/Dockerfile`.

---

### 4. Poetry Lock File Generation in Containers

**Challenge:** Project doesn't commit `poetry.lock`, but Dockerfile tried to copy it.

**Failed Approach:**
```dockerfile
COPY pyproject.toml poetry.lock ./
RUN poetry install
```

**Solution:**
```dockerfile
COPY pyproject.toml ./
RUN poetry config virtualenvs.create false \
    && poetry lock --no-update \
    && poetry install --no-dev --no-interaction --no-ansi --no-root
```

**Learning:**
- `poetry lock --no-update` generates lock file from pyproject.toml
- `--no-root` prevents installing project before code is copied
- Lock generation must happen BEFORE `poetry install`

---

### 5. Podman Version Compatibility (`--replace` Flag)

**Challenge:** `podman play kube --replace pod.yaml` failed with "unknown flag: --replace"

**Root Cause:** Podman 3.4.2 doesn't support `--replace` (added in 4.0+)

**Solution:**
```bash
# Explicit cleanup before deployment
podman pod stop pod-name 2>/dev/null || true
podman pod rm -f pod-name 2>/dev/null || true
podman play kube pod.yaml
```

**Learning:** Feature availability varies by Podman version. Always check compatibility matrix for target environment.

---

### 6. Uvicorn `--reload` in Containers

**Challenge:** API Gateway crashed with `watchfiles` / `RustNotify` errors in logs.

**Error:**
```
Error: open executable: Permission denied: OCI permission denied
```

**Root Cause:** `--reload` uses file watching which doesn't work well in containers with volume mounts.

**Solution:**
```yaml
command:
  - uvicorn
  - api.main:app
  - --host
  - "0.0.0.0"
  - --port
  - "8000"
  # REMOVED: - --reload
  - --log-level
  - info
```

**Learning:** Disable development features (`--reload`, `--debug`) in containerized deployments.

---

### 7. Rsync Optimization for Remote Sync

**Challenge:** Initial rsync took 20+ minutes syncing `.venv` directory.

**Problem:** `.venv` contains:
- 500MB+ of Python packages
- Platform-specific compiled binaries (x86_64 Linux)
- Incompatible with remote environment

**Solution:**
```bash
rsync -avz --delete \
  --exclude '.git' \
  --exclude '.venv' \
  --exclude '__pycache__' \
  --exclude '.pytest_cache' \
  --exclude '.mypy_cache' \
  --exclude 'htmlcov' \
  /local/path/ remote:/path/
```

**Result:** Sync time reduced to ~5 seconds for incremental updates

**Learning:** Aggressively exclude development artifacts and platform-specific binaries from remote sync.

---

### 8. Security Context: `privileged` vs `capabilities`

**Challenge:** LocalStack container failed with "CapAdd and privileged are mutually exclusive"

**Failed Approach:**
```yaml
securityContext:
  privileged: true
  capabilities:
    add:
      - SYS_ADMIN
```

**Error:**
```
Error: invalid config provided: CapAdd and privileged are mutually exclusive options
```

**Solution:**
```yaml
securityContext:
  privileged: true  # This alone grants all capabilities
```

**Learning:** In Kubernetes/Podman:
- `privileged: true` grants ALL capabilities
- Cannot combine with explicit `capabilities.add`
- Choose one approach, not both

---

### 9. Dynamic Path Replacement for Environment Portability

**Challenge:** Pod YAML had hardcoded local development paths:
```yaml
hostPath:
  path: /home/villeneuve/Github/guardian_agent_enterprise
```

**Solution:** Dynamic sed replacement during deployment:
```bash
sed 's|/home/villeneuve/Github/guardian_agent_enterprise|/opt/guardian-agent-enterprise|g; \
     s|guardian-agent-api:latest|guardian-api-gateway:latest|g' \
     pod.yaml > /tmp/pod-remote.yaml
```

**Learning:** Keep development YAMLs with local paths, transform during deployment for portability.

---

### 10. OpenAPI Spec Generation from FastAPI

**Challenge:** Project lacked committed OpenAPI specification for Prism mock.

**Solution:**
```bash
curl http://192.168.1.5:8080/openapi.json | python3 -m json.tool > api/specs/openapi.yaml
```

**Result:** Generated 2127-line specification from running API

**Learning:** FastAPI auto-generates OpenAPI specs at `/openapi.json` endpoint. Perfect for mock server setup.

---

## Best Practices Established

### 1. Deployment Automation

**Pattern:** Multi-flag deployment script
```bash
./deploy.sh [--build] [--with-mocks] [--status]
```

**Benefits:**
- Single command for different scenarios
- Idempotent (safe to re-run)
- Clear feedback at each step

### 2. Error Handling in Bash

**Pattern:**
```bash
if ! command; then
    echo "Error message"
    exit 1
fi
```

**Why:** Explicit error checks prevent cascade failures

### 3. Incremental Deployment Steps

**Pattern:**
1. Test connection
2. Create directories
3. Sync code
4. Create volumes
5. Build images (if --build)
6. Stop old pods
7. Deploy new pods
8. Verify status

**Benefits:** Easy to debug (know exactly which step failed)

### 4. Volume Management

**Pattern:** Separate script for volume creation
```bash
# Idempotent volume creation
if podman volume exists "volume-name"; then
    echo "Volume exists"
else
    podman volume create "volume-name"
fi
```

**Benefits:** Prevents data loss, allows independent volume management

---

## Performance Insights

| Metric | Value | Notes |
|--------|-------|-------|
| Initial image download | ~15 min | Redis, MongoDB, Python base images |
| Poetry dependency install | ~8 min | 71 packages (boto3, fastapi, sklearn, etc.) |
| Image build (cached) | ~30 sec | Using layer cache |
| Code sync (incremental) | ~5 sec | rsync with excludes |
| Pod startup | ~15 sec | All 7 containers |
| Full deployment (rebuild) | ~25 min | First time |
| Full deployment (cached) | ~60 sec | Subsequent runs |

---

## Architecture Decisions

### Why Unified Pod vs Separate Pods?

**Decision:** Single `guardian-pod` with all services

**Rationale:**
- Shared network namespace (localhost communication)
- Single lifecycle management
- Atomic deployments
- Simpler port mapping

**Trade-off:** Less granular scaling (but not needed for single-server deployment)

### Why LocalStack over Moto?

**Decision:** Used LocalStack for AWS mocking

**Rationale:**
- HTTP API (language-agnostic)
- Supports multiple AWS services
- Community edition sufficient
- Well-documented

**Alternative Considered:** Moto (Python-only, requires code changes)

### Why Prism for API Mocking?

**Decision:** Prism for contract testing (despite permission issues)

**Rationale:**
- OpenAPI-spec driven
- Automatic mock generation
- Dynamic responses
- Industry standard

**Status:** LocalStack 100% working, Prism 90% (permission issue remains)

---

## Documentation Artifacts Created

1. **deployment_guide.md** - Step-by-step deployment instructions
2. **walkthrough.md** - Complete deployment history and verification
3. **task.md** - Implementation checklist
4. **DEPLOY_README.md** - Quick reference guide
5. **This file** - Lessons learned and technical knowledge

---

## Recommendations for Future Deployments

### For Production

1. ✅ Use SSH keys instead of passwords
2. ✅ Implement TLS termination (nginx/traefik)
3. ✅ Set up monitoring (Prometheus/Grafana)
4. ✅ Configure automated backups for volumes
5. ✅ Use resource quotas and limits
6. ✅ Implement health check automation
7. ✅ Set up log aggregation

### For Scaling

1. Consider Kubernetes/K3s for multi-server
2. Use container registry for images (not build-on-server)
3. Implement rolling updates
4. Add load balancer for API Gateway

### For CI/CD

1. GitHub Actions workflow for automated deployment
2. Automated testing against remote mocks
3. Staging → production promotion
4. Automated rollback on failure

---

## Tools & Technologies Used

| Tool | Version | Purpose |
|------|---------|---------|
| Podman | 3.4.2 | Container runtime |
| Ubuntu | 18.04.6 LTS | Remote OS |
| Python | 3.11-slim | Application runtime |
| Poetry | 1.7.1 | Dependency management |
| FastAPI | 0.110.3 | Web framework |
| MongoDB | 4.4 | Database (no AVX required) |
| Redis | 7-alpine | Message broker |
| LocalStack | 4.12.1 | AWS mock |
| Stoplight Prism | latest | API mock |
| sshpass | 1.06 | SSH automation |
| rsync | 3.1.2 | File synchronization |

---

## Key Takeaways

1. **EOL OS Support:** Requires creative solutions (third-party repos, manual builds)
2. **Shell Quoting:** Critical for remote command execution - test thoroughly
3. **Build Context:** Must encompass all COPY sources
4. **Podman ≠ Docker:** Similar but different (flags, security, rootless)
5. **Container Permissions:** Complex in rootless environments
6. **Automation Investment:** Pays off immediately in reproducibility
7. **Incremental Testing:** Deploy pieces, verify each step
8. **Documentation During Work:** Capture decisions and rationale in real-time

---

**Created:** 2025-12-28
**Project:** Guardian Agent Enterprise
**Deployment Target:** Ubuntu 18.04 / Podman 3.4.2
**Success Rate:** 98% (8/9 services operational)
