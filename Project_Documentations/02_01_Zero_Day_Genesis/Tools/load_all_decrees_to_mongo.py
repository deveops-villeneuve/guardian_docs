#!/usr/bin/env python3
"""
Load ALL Decrees to MongoDB - Uploads complete decree collection.

Usage:
    python load_all_decrees_to_mongo.py

Author: Guardian Agent Enterprise
Date: 2026-01-03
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
COLLECTION_NAME = "admin_decrees"

DECREE_BASE = Path(os.getenv("DECREE_BASE", "Project_Documentations/17_Decree_Schema"))


def load_decrees_from_directory(base_path: Path) -> list[dict]:
    """Load all decree JSON files from a directory recursively."""
    decrees = []
    skip_files = {
        "decree_base.schema.json",
        "generation_stats.json",
        "complete_generation_stats.json",
    }

    for json_file in base_path.rglob("*.json"):
        if json_file.name in skip_files:
            continue

        try:
            with open(json_file) as f:
                decree = json.load(f)
                decree["source_file"] = str(json_file.relative_to(DECREE_BASE))
                decree["loaded_at"] = datetime.utcnow().isoformat()

                # Remove keys starting with $ (e.g., $schema) as mongo doesn't allow them
                keys_to_remove = [k for k in decree if k.startswith("$")]
                for k in keys_to_remove:
                    del decree[k]

                decrees.append(decree)
        except json.JSONDecodeError as e:
            print(f"⚠️ Error parsing {json_file}: {e}")

    return decrees


def main():
    """Main loader function."""
    print("📤 Guardian Complete Decree MongoDB Loader")
    print("=" * 60)
    print(f"   MongoDB URI: {MONGO_URI}")
    print(f"   Database: {DB_NAME}")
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

    # Load all decrees
    print("\n📂 Loading ALL decrees from files...")
    all_decrees = load_decrees_from_directory(DECREE_BASE)
    print(f"📊 Total decrees to load: {len(all_decrees)}")

    if not all_decrees:
        print("❌ No decrees found")
        return

    # Clear existing
    delete_result = collection.delete_many({})
    print(f"🧹 Cleared {delete_result.deleted_count} existing decrees")

    # Insert in batches of 1000
    batch_size = 1000
    total_inserted = 0

    for i in range(0, len(all_decrees), batch_size):
        batch = all_decrees[i : i + batch_size]
        try:
            result = collection.insert_many(batch)
            total_inserted += len(result.inserted_ids)
            print(
                f"   ✅ Batch {i//batch_size + 1}: {len(result.inserted_ids)} decrees"
            )
        except Exception as e:
            print(f"   ❌ Batch {i//batch_size + 1} error: {e}")

    print(f"\n✅ Total inserted: {total_inserted}")

    # Summary
    print("\n📊 Summary by Batch:")
    for doc in collection.aggregate(
        [{"$group": {"_id": "$batch", "count": {"$sum": 1}}}, {"$sort": {"_id": 1}}]
    ):
        print(f"   {doc['_id'] or 'manual'}: {doc['count']}")

    print("\n📊 Summary by Action:")
    for doc in collection.aggregate(
        [{"$group": {"_id": "$action", "count": {"$sum": 1}}}, {"$sort": {"count": -1}}]
    ):
        print(f"   {doc['_id']}: {doc['count']}")

    print("\n📊 Summary by Risk Level:")
    for doc in collection.aggregate(
        [
            {"$group": {"_id": "$risk_level", "count": {"$sum": 1}}},
            {"$sort": {"count": -1}},
        ]
    ):
        if doc["_id"]:
            print(f"   {doc['_id']}: {doc['count']}")

    total = collection.count_documents({})
    print(f"\n✅ Total decrees in MongoDB: {total}")

    client.close()


if __name__ == "__main__":
    main()
