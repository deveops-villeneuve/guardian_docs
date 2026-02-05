#!/bin/bash
# MongoDB Import Script for AWS RA Collections
# Compatible with MongoDB 4.4+

MONGO_URI="${MONGO_URI:-mongodb://localhost:27017}"
DB_NAME="${DB_NAME:-guardian_aws}"

echo "🦅 Importing AWS RA Collections..."
echo "   MongoDB URI: $MONGO_URI"
echo "   Database: $DB_NAME"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="aws_categories" --file="aws_categories.json" --jsonArray --drop
echo "✅ Imported aws_categories"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="aws_services" --file="aws_services.json" --jsonArray --drop
echo "✅ Imported aws_services"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="aws_regions" --file="aws_regions.json" --jsonArray --drop
echo "✅ Imported aws_regions"

mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="aws_availability_zones" --file="aws_availability_zones.json" --jsonArray --drop
echo "✅ Imported aws_availability_zones"

mongosh "$MONGO_URI/$DB_NAME" --eval '
db.aws_categories.createIndex({ "category_id": 1 });
db.aws_services.createIndex({ "service_name": 1 });
db.aws_services.createIndex({ "category_id": 1 });
db.aws_regions.createIndex({ "region_id": 1 });
db.aws_regions.createIndex({ "geography": 1 });
db.aws_availability_zones.createIndex({ "zone_id": 1 });
db.aws_availability_zones.createIndex({ "region_id": 1 });
print("✅ Indexes created");
'

echo ""
echo "🎉 Import complete!"
