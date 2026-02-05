---
codex: Guardian Agent Enterprise
volume: "Vol_04_Terra_Firma"
volume_title: "O Território Físico"
chapter_id: "Ch_b638cf_AUTOSCALING"
original_path: "infrastructure/aws/AUTOSCALING.md"
migration_date: "2026-01-31"
---

# Autoscaling

> *From 📙 O Território Físico | Source: `infrastructure/aws/AUTOSCALING.md`*

---

# Auto Scaling Configuration Example

## Scheduled Scaling - Business Hours Only

This configuration automatically:

- **Scales UP** Monday-Friday at 08:00 UTC
- **Scales DOWN** Daily at 18:00 UTC (to 0 tasks)
- **Saves ~67% costs** (~$522/month)

## Schedule Configuration

### Cron Expression Format

```
cron(minute hour day month weekday year)
```

Examples:

- `cron(0 8 ? * MON-FRI *)` - Mon-Fri at 08:00 UTC
- `cron(0 18 * * ? *)` - Every day at 18:00 UTC
- `cron(0 12 ? * SAT-SUN *)` - Weekends at 12:00 UTC

### Timezone Considerations

**UTC vs Local Time:**

- **US East (EST)**: UTC - 5 hours
  - Business hours 08:00-18:00 EST = 13:00-23:00 UTC
  - Use: `cron(0 13 ? * MON-FRI *)` (scale up)
  - Use: `cron(0 23 * * ? *)` (scale down)

- **US East (EDT - Summer)**: UTC - 4 hours
  - Business hours 08:00-18:00 EDT = 12:00-22:00 UTC

- **São Paulo (BRT)**: UTC - 3 hours
  - Business hours 08:00-18:00 BRT = 11:00-21:00 UTC

## Service Configuration

```hcl
services = {
  api-core = {
    min_capacity       = 0          # Off-hours minimum
    max_capacity       = 10         # Maximum tasks allowed
    target_cpu         = 70         # CPU target for auto-scaling
    target_memory      = 80         # Memory target for auto-scaling
    scale_up_cron      = "cron(0 8 ? * MON-FRI *)"
    scale_down_cron    = "cron(0 18 * * ? *)"
    business_hours_min = 2          # Minimum during business hours
    business_hours_max = 10         # Maximum during business hours
  }
}
```

## Cost Savings

| Schedule | Monthly Cost | Annual Cost | Savings vs 24/7 |
|----------|--------------|-------------|-----------------|
| 24/7 | $773 | $9,276 | Baseline |
| Business Hours (50h/week) | $251 | $3,012 | **$6,264/year (67%)** |
| Extended Hours (80h/week) | $402 | $4,824 | $4,452/year (48%) |

## Custom Schedules

### Extended Business Hours (7am-7pm)

```hcl
scale_up_cron   = "cron(0 7 ? * MON-FRI *)"
scale_down_cron = "cron(0 19 * * ? *)"
```

### Weekend Maintenance (Sat 10am-2pm)

```hcl
scale_up_cron   = "cron(0 10 ? * SAT *)"
scale_down_cron = "cron(0 14 ? * SAT *)"
```

### 24/5 (Mon-Fri all day)

```hcl
scale_up_cron   = "cron(0 0 ? * MON *)"    # Monday 00:00
scale_down_cron = "cron(59 23 ? * FRI *)"  # Friday 23:59
```

## Monitoring

View scheduled actions:

```bash
aws application-autoscaling describe-scheduled-actions \
  --service-namespace ecs \
  --resource-id "service/guardian-agent-dev/api-core"
```

Test immediately:

```bash
# Manually scale up
aws ecs update-service \
  --cluster guardian-agent-dev \
  --service api-core \
  --desired-count 2

# Manually scale down
aws ecs update-service \
  --cluster guardian-agent-dev \
  --service api-core \
  --desired-count 0
```
