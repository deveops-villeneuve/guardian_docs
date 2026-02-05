#!/usr/bin/env python3
"""
Decree Generator - Generates decree JSON schemas from ISIS AWS mock operations.
"""

import json
import re
from datetime import datetime
from pathlib import Path

from decree_config import ACTION_MAPPINGS, DECREE_SERVICE_CATEGORIES, PRIORITY_MAPPINGS

ISIS_BASE = Path("Project_Documentations/16_Mockups_ISIS")
DECREE_BASE = Path("Project_Documentations/17_Decree_Schema")
SERVICES_DIR = DECREE_BASE / "services"


def get_category(service: str) -> str:
    return DECREE_SERVICE_CATEGORIES.get(service, "other")


def get_action_type(operation: str) -> str:
    for prefix, action in ACTION_MAPPINGS.items():
        if operation.startswith(prefix):
            return action
    return "FLAG_ONLY"


def generate_decree_id(index: int) -> str:
    return f"DEC-{index:03d}"


def operation_to_decree_name(service: str, operation: str) -> str:
    readable = re.sub(r"([A-Z])", r" \1", operation).strip()
    return f"{service.upper()}: {readable}"


def create_decree_schema(
    decree_id: str, service: str, operation: str, category: str, action_type: str
) -> dict:
    priority = PRIORITY_MAPPINGS.get(action_type, "MEDIUM")
    tier = (
        "PLATINUM"
        if action_type == "TERMINATE"
        else "PREMIUM"
        if action_type in ["AUTO_REMEDIATE", "BLOCK"]
        else "STANDARD"
    )

    return {
        "$schema": "../../decree_base.schema.json",
        "id": decree_id,
        "name": operation_to_decree_name(service, operation),
        "description": f"Policy decree for {service} {operation} operation",
        "category": category.upper(),
        "service": service,
        "operation": operation,
        "action": action_type,
        "priority": priority,
        "status": "DRAFT",
        "tier_required": tier,
        "remediation": {"operation": operation, "parameters": {}}
        if action_type in ["AUTO_REMEDIATE", "TERMINATE"]
        else None,
        "generated_at": datetime.utcnow().isoformat(),
        "is_auto_generated": True,
    }


def find_policy_operations() -> list[tuple[str, str, Path]]:
    operations = []
    for service_dir in ISIS_BASE.iterdir():
        if not service_dir.is_dir():
            continue
        client_dir = service_dir / "client"
        if not client_dir.exists():
            continue
        for json_file in client_dir.glob("*Policy*.json"):
            operations.append((service_dir.name, json_file.stem, json_file))
    return sorted(operations, key=lambda x: (x[0], x[1]))


def main():
    print("🔧 Guardian Decree Generator")
    operations = find_policy_operations()
    print(f"📊 Found {len(operations)} policy operations")

    categories = {get_category(s) for s, _, _ in operations}
    for cat in categories:
        (SERVICES_DIR / cat).mkdir(parents=True, exist_ok=True)

    decree_count, stats = 10, {"total": 0, "by_category": {}, "by_action": {}}
    for service, operation, _ in operations:
        category, action_type = get_category(service), get_action_type(operation)
        if action_type == "MONITOR":
            continue

        decree = create_decree_schema(
            generate_decree_id(decree_count), service, operation, category, action_type
        )
        output_dir = SERVICES_DIR / category / service
        output_dir.mkdir(parents=True, exist_ok=True)
        with open(output_dir / f"{operation}.json", "w") as f:
            json.dump(decree, f, indent=2)

        stats["total"] += 1
        stats["by_category"][category] = stats["by_category"].get(category, 0) + 1
        stats["by_action"][action_type] = stats["by_action"].get(action_type, 0) + 1
        decree_count += 1

    print(f"\n📊 Generated {stats['total']} decrees")


if __name__ == "__main__":
    main()
