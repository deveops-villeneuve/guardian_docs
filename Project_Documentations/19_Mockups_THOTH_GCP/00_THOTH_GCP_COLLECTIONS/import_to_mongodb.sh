#!/bin/bash
# MongoDB Import Script for GCP THOTH Collections
# Compatible with MongoDB 4.4+

MONGO_URI="${MONGO_URI:-mongodb://localhost:27017}"
DB_NAME="${DB_NAME:-guardian_gcp}"

echo "🐏 Importing GCP THOTH Collections..."
echo "   MongoDB URI: $MONGO_URI"
echo "   Database: $DB_NAME"

# Import categories
mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="gcp_categories" \
    --file="gcp_categories.json" --jsonArray --drop
echo "✅ Imported gcp_categories"

# Import services
mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="gcp_services" \
    --file="gcp_services.json" --jsonArray --drop
echo "✅ Imported gcp_services"

# Import scanner config
mongoimport --uri="$MONGO_URI" --db="$DB_NAME" --collection="gcp_scanner_config" \
    --file="gcp_scanner_config.json" --jsonArray --drop
echo "✅ Imported gcp_scanner_config"

# Create indexes
mongosh "$MONGO_URI/$DB_NAME" --eval '
db.gcp_categories.createIndex({ "category_id": 1 });
db.gcp_services.createIndex({ "service_name": 1 });
db.gcp_services.createIndex({ "category_id": 1 });
db.gcp_scanner_config.createIndex({ "service_name": 1 });
print("✅ Indexes created");
'

echo ""
echo "🎉 Import complete!"
echo "   Collections: gcp_categories, gcp_services, gcp_scanner_config"
