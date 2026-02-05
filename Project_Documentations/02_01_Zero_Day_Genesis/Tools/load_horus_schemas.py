#!/usr/bin/env python3
"""
Load Horus Schemas - Ingests Horus Protocol reference schemas into MongoDB.
Target Collection: reference_schemas

Usage:
    python load_horus_schemas.py

Author: Guardian Agent Enterprise
Date: 2026-01-13
"""

import json
import os
from datetime import datetime
from pathlib import Path

try:
    from pymongo import MongoClient
except ImportError:
    print("❌ pymongo not installed. Run: pip install pymongo")
    exit(1)

# Configuration
MONGO_URI = os.getenv("MONGODB_URI", "mongodb://localhost:27017")
DB_NAME = os.getenv("MONGODB_DB", "guardian_agent")
COLLECTION_NAME = "reference_schemas"

HORUS_BASE = Path(
    os.getenv("HORUS_BASE", "Project_Documentations/12_Schema_Horus_Protocol")
)


def load_schemas_recursively(base_path: Path) -> list[dict]:
    """Load all JSON files from directory recursively as schemas."""
    schemas = []

    if not base_path.exists():
        return schemas

    for json_file in base_path.rglob("*.json"):
        try:
            with open(json_file) as f:
                content = json.load(f)

                # Wrap content in a structure better suited for Mongo lookup
                schema_entry = {
                    "protocol": "HORUS",
                    "provider": "AWS",
                    "service": json_file.parent.parent.name
                    if json_file.parent.name == "client"
                    else json_file.parent.name,
                    "operation": json_file.stem,
                    "path": str(json_file.relative_to(base_path)),
                    "definition": content,
                    "ingested_at": datetime.utcnow(),
                }
                schemas.append(schema_entry)
        except json.JSONDecodeError as e:
            print(f"⚠️ Error parsing {json_file}: {e}")
        except Exception as e:
            print(f"⚠️ Error reading {json_file}: {e}")

    return schemas


def main():
    print("📜 Guardian Horus Schema Loader")
    print("=" * 50)
    print(f"   MongoDB URI: {MONGO_URI}")
    print(f"   Collection: {COLLECTION_NAME}")
    print()

    # Connect to MongoDB
    try:
        client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=5000)
        client.admin.command("ping")
        print("✅ Connected to MongoDB")
    except Exception as e:
        print(f"❌ Failed to connect to MongoDB: {e}")
        return

    db = client[DB_NAME]
    collection = db[COLLECTION_NAME]

    # Load schemas
    print("\n📂 Scanning Horus directory...")
    all_schemas = load_schemas_recursively(HORUS_BASE)

    if not all_schemas:
        print("❌ No schemas found to load")
        return

    print(f"📊 Found {len(all_schemas)} schemas")

    # Clear existing Horus schemas
    delete_result = collection.delete_many({"protocol": "HORUS"})
    print(f"🧹 Cleared {delete_result.deleted_count} existing entries")

    # Insert new
    try:
        if all_schemas:
            result = collection.insert_many(all_schemas)
            print(f"✅ Inserted {len(result.inserted_ids)} schemas")
    except Exception as e:
        print(f"❌ Error inserting schemas: {e}")
        return

    # Create indexes for lookup
    collection.create_index([("service", 1), ("operation", 1)])
    collection.create_index([("protocol", 1)])
    print("✅ Verified Indexes")

    total = collection.count_documents({})
    print(f"\n✅ Total references in {COLLECTION_NAME}: {total}")

    client.close()


if __name__ == "__main__":
    main()
