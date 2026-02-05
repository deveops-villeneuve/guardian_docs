---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_c4937e_CHAOS_STRATEGY"
original_path: "Project_Documentations/03_Testing/04_chaos/CHAOS_STRATEGY.md"
migration_date: "2026-01-31"
---

# Chaos Strategy

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/04_chaos/CHAOS_STRATEGY.md`*

---

# CHAOS STRATEGY DECK

> "Order assumes; Chaos proves."

## 1. The Monkey Protocol

The **Chaos Monkey** is a script designed to test the resilience of the Guardian Agent Enterprise microservices stack. It operates on the principle of "Testing in Production" (simulated via `podman`).

### Target Specs

- **Environment**: Local Podman Pod (`guardian-microservices`).
- **Victims**: Stateless services (`api-gateway`, `bot-service`, `finance-service`, `executor-core`).
- **Sanctuary**: Stateful persistent layers (`mongodb`, `redis`, `localstack`) are excluded in Level 1 drills.

## 2. The Drill (Level 1)

1. **Assault**: The Monkey selects a random eligible container.
2. **Impact**: Executes `podman stop <container_id>`.
3. **Observation**:
   - Monitoring logs for error spikes.
   - Verifying `restartPolicy=always` kicks in.
4. **Verification**:
   - Run `tests/microservices/test_bot_service.py` immediately after the kill.
   - If the request fails -> **System Fragile**.
   - If the request retries/succeeds -> **System Resilient**.

## 3. Automation

The script `infrastructure/scripts/chaos_monkey.sh` implements this logic.

```bash
./infrastructure/scripts/chaos_monkey.sh --interval 10s --duration 1m
```

## 4. The Drill (Level 2: AWS Fargate) ☁️

> **Scope**: AWS ECS Fargate Cluster (`guardian-agent`).

1. **Assault**: The Monkey targets ECS Tasks instead of Containers.
2. **Impact**: Executes `aws ecs stop-task --task <task_id>`.
3. **Logic**:
   - List Services in Cluster.
   - Filter for targets: `api-gateway`, `celery-worker-*`.
   - Select random Service -> Select random Task.
   - Kill Task.
4. **Resilience**:
   - AWS ECS Service Auto-Scaling should immediately provision a replacement.
   - ALB (Application Load Balancer) should reroute traffic.

## 5. Cloud Automation

The script `infrastructure/scripts/aws_chaos_monkey.sh` implements this logic.

```bash
./infrastructure/scripts/aws_chaos_monkey.sh --cluster guardian-agent --region us-east-1
```
