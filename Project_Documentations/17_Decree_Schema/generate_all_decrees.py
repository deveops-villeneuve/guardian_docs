#!/usr/bin/env python3
"""
Complete AWS Decree Generator - Generates decrees for ALL 17,815 AWS operations.

Divides into batches by AWS service category for manageable processing.
Uses risk classification to prioritize high-impact operations.

Usage:
    python generate_all_decrees.py

Author: Guardian Agent Enterprise
Date: 2026-01-03
"""

import json
from collections import defaultdict
from datetime import datetime
from pathlib import Path

from decree_generator import create_decree_schema

# Import from modular components
from service_categories import SERVICE_CATEGORIES, get_batch_for_service

# Paths
ISIS_BASE = Path("Project_Documentations/16_Mockups_ISIS")
THOTH_BASE = Path("Project_Documentations/16_Mockups_THOTH_GCP")
DECREE_BASE = Path("Project_Documentations/17_Decree_Schema")
ALL_DECREES_DIR = DECREE_BASE / "all_operations"


def find_all_operations() -> dict[str, list[tuple[str, Path]]]:
    """Find ALL operations in ISIS (AWS) and THOTH (GCP) mocks, organized by service."""
    operations_by_service = defaultdict(list)

    # 1. Process ISIS (AWS)
    if ISIS_BASE.exists():
        for service_dir in sorted(ISIS_BASE.iterdir()):
            if not service_dir.is_dir():
                continue

            service = service_dir.name
            client_dir = service_dir / "client"

            if not client_dir.exists():
                continue

            for json_file in sorted(client_dir.glob("*.json")):
                operation = json_file.stem
                operations_by_service[service].append((operation, json_file))

    # 2. Process THOTH (GCP)
    if THOTH_BASE.exists():
        for service_dir in sorted(THOTH_BASE.iterdir()):
            if not service_dir.is_dir():
                continue

            service = f"gcp_{service_dir.name}"  # Prefix to avoid collision
            client_dir = service_dir / "client"

            if not client_dir.exists():
                continue

            for json_file in sorted(client_dir.glob("*.json")):
                operation = json_file.stem
                operations_by_service[service].append((operation, json_file))

    return operations_by_service


def main():
    """Main generator function with batch processing."""
    print("🔧 Guardian Complete Decree Generator (AWS + GCP)")
    print("=" * 60)
    print("   Processing operations from ISIS (AWS) and THOTH (GCP)")
    print()

    # Find all operations
    operations_by_service = find_all_operations()
    total_ops = sum(len(ops) for ops in operations_by_service.values())
    print(
        f"📊 Found {total_ops} operations across {len(operations_by_service)} services"
    )

    # Create batch directories
    batches = set(SERVICE_CATEGORIES.values())
    batches.add("99_other")

    for batch in batches:
        batch_dir = ALL_DECREES_DIR / batch
        batch_dir.mkdir(parents=True, exist_ok=True)

    # Process by service
    decree_count = 100  # Start at DEC-100 for batch generated
    stats = {
        "total": 0,
        "by_batch": defaultdict(int),
        "by_action": defaultdict(int),
        "by_risk": defaultdict(int),
        "skipped_monitor": 0,
        "services_processed": 0,
    }

    for service, operations in operations_by_service.items():
        # Determine batch using modular function
        batch = get_batch_for_service(service)
        raw_service_name = service.replace("gcp_", "")

        service_dir = ALL_DECREES_DIR / batch / raw_service_name
        service_dir.mkdir(parents=True, exist_ok=True)

        service_count = 0
        for operation, _source_file in operations:
            decree_id = f"DEC-{decree_count:05d}"
            decree = create_decree_schema(decree_id, service, operation, batch)

            if decree is None:
                stats["skipped_monitor"] += 1
                continue

            # Save decree
            output_file = service_dir / f"{operation}.json"
            with open(output_file, "w") as f:
                json.dump(decree, f, indent=2)

            # Update stats
            stats["total"] += 1
            stats["by_batch"][batch] += 1
            stats["by_action"][decree["action"]] += 1
            stats["by_risk"][decree["risk_level"]] += 1

            decree_count += 1
            service_count += 1

        if service_count > 0:
            stats["services_processed"] += 1
            print(f"   ✅ {service}: {service_count} decrees")

    # Print summary
    print("\n" + "=" * 60)
    print("📊 Generation Complete!")
    print(f"   Total decrees generated: {stats['total']}")
    print(f"   Services processed: {stats['services_processed']}")
    print(f"   Skipped (monitor-only): {stats['skipped_monitor']}")

    print("\n📦 By Batch:")
    for batch, count in sorted(stats["by_batch"].items()):
        print(f"     {batch}: {count}")

    print("\n🎯 By Action Type:")
    for action, count in sorted(stats["by_action"].items(), key=lambda x: -x[1]):
        print(f"     {action}: {count}")

    print("\n⚠️ By Risk Level:")
    for risk, count in sorted(stats["by_risk"].items(), key=lambda x: -x[1]):
        print(f"     {risk}: {count}")

    # Save comprehensive stats
    stats_file = DECREE_BASE / "complete_generation_stats.json"
    with open(stats_file, "w") as f:
        json.dump(
            {
                "total_generated": stats["total"],
                "skipped_monitor": stats["skipped_monitor"],
                "services_processed": stats["services_processed"],
                "by_batch": dict(stats["by_batch"]),
                "by_action": dict(stats["by_action"]),
                "by_risk": dict(stats["by_risk"]),
                "generated_at": datetime.utcnow().isoformat(),
                "source": "16_Mockups_ISIS (complete)",
            },
            f,
            indent=2,
        )

    print(f"\n✅ Stats saved to: {stats_file}")


if __name__ == "__main__":
    main()
