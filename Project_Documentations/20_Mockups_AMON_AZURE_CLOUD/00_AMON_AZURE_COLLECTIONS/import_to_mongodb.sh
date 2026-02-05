#!/bin/bash
# MongoDB Import Script for Azure AMON Collections
# Compatible with MongoDB 4.4+

MONGO_URI="${MONGO_URI:-mongodb://localhost:27017}"
DB_NAME="${DB_NAME:-guardian_azure}"

echo "🔷 Importing Azure AMON Collections..."
echo "   MongoDB URI: $MONGO_URI"
echo "   Database: $DB_NAME"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="azure_categories" --file="azure_categories.json" --jsonArray --drop
echo "✅ Imported azure_categories"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="azure_services" --file="azure_services.json" --jsonArray --drop
echo "✅ Imported azure_services"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="azure_regions" --file="azure_regions.json" --jsonArray --drop
echo "✅ Imported azure_regions"

mongosh "$MONGO_URI/$DB_NAME" --eval '
db.azure_categories.createIndex({ "category_id": 1 });
db.azure_services.createIndex({ "service_name": 1 });
db.azure_services.createIndex({ "category_id": 1 });
db.azure_regions.createIndex({ "region_id": 1 });
db.azure_regions.createIndex({ "geography": 1 });
print("✅ Indexes created");
'

echo ""
echo "🎉 Import complete!"
