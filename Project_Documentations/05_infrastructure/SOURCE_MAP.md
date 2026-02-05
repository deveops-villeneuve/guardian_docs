# 🏗️ Infrastructure - Source Map

> Mapping between Infrastructure documentation and source code

## Container Infrastructure

| Component | Source Path | Description |
|-----------|-------------|-------------|
| **Podman Deploy** | `deploy/podman/` | Sovereign deployment |
| **Pod Manifest** | `deploy/podman/guardian-pod-sovereign.yaml` | Pod definition |
| **Deploy Script** | `deploy/podman/deploy_sovereign.sh` | Deployment automation |

## Kubernetes

| Manifest | Source Path |
|----------|-------------|
| Deployments | `k8s/deployments/` |
| Services | `k8s/services/` |
| ConfigMaps | `k8s/configmaps/` |
| Secrets | `k8s/secrets/` |

## Docker Images

| Image | Source Path |
|-------|-------------|
| Agent | `docker/Dockerfile.agent` |
| API | `docker/Dockerfile.api` |
| Worker | `docker/Dockerfile.worker` |
| MCP | `src/mcp/Dockerfile` |

## Database Infrastructure

| Database | Client Source |
|----------|---------------|
| MongoDB | `src/guardian_agent/clients/mongodb.py` |
| Redis | `src/guardian_agent/clients/redis.py` |
| PostgreSQL | `src/guardian_agent/clients/postgres.py` |

## Task Infrastructure

| Component | Source Path |
|-----------|-------------|
| Celery App | `src/guardian_agent/tasks/celery_app.py` |
| Workers | `src/guardian_agent/tasks/workers/` |
| Flower | `src/guardian_agent/tasks/flower/` |

## Network & Security

| Component | Source Path |
|-----------|-------------|
| API Gateway | `src/guardian_agent/api/` |
| Authentication | `src/guardian_agent/auth/` |
| SSL/TLS | `deploy/ssl/` |

## Related Documentation

- Sovereign Codex: `The_Sovereign_Codex/Vol_04_Terra_Firma/`

---

*Source Truth Mapping for Infrastructure domain*
