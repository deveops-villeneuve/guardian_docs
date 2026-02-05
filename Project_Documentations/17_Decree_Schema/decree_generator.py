"""
Decree Schema Generator Module.

Functions for creating and saving decree JSON schemas.
"""

import re
from datetime import datetime
from typing import Any

from .risk_classifier import get_action_type, get_priority, get_risk_level, get_tier


def create_decree_schema(
    decree_id: str,
    service: str,
    operation: str,
    batch: str,
) -> dict[str, Any] | None:
    """Create a comprehensive decree JSON schema."""
    action_type = get_action_type(operation)
    risk_level = get_risk_level(operation)
    priority = get_priority(risk_level, action_type)
    tier = get_tier(action_type, risk_level)

    # Skip monitor-only for non-security operations
    if action_type == "MONITOR" and risk_level == "LOW":
        return None

    readable_name = re.sub(r"([A-Z])", r" \1", operation).strip()

    return {
        "$schema": "../../decree_base.schema.json",
        "id": decree_id,
        "name": f"{service.upper()}: {readable_name}",
        "description": f"Decree for {service} {operation} - Risk: {risk_level}",
        "category": batch.split("_", 1)[1].upper() if "_" in batch else "OTHER",
        "issuer": "guardian_batch_generator",
        "provider": "GCP"
        if "thoth" in str(batch).lower() or batch.startswith("gcp_")
        else "AWS",
        "service": service,
        "operation": operation,
        "target_resource": f"{service}_resource",
        "trigger_condition": {
            "operation": operation,
            "service": service,
            "risk_level": risk_level,
        },
        "action": action_type,
        "priority": priority,
        "risk_level": risk_level,
        "status": "DRAFT",
        "tier_required": tier,
        "batch": batch,
        "remediation": {"operation": operation, "parameters": {}}
        if action_type in ["AUTO_REMEDIATE", "TERMINATE"]
        else None,
        "notification": {
            "enabled": action_type != "MONITOR",
            "channels": ["email"]
            if risk_level != "CRITICAL"
            else ["email", "slack", "sns"],
            "recipients": ["security@company.com"],
        },
        "generated_at": datetime.utcnow().isoformat(),
        "is_auto_generated": True,
    }
