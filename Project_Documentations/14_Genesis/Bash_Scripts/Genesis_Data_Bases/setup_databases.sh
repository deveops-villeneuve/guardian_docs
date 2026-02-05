#!/bin/bash
# ============================================================
# Genesis Data Bases Setup
# ============================================================
# Configura MongoDB, Redis e Postgres para Guardian Agent
# Uso: ./setup_databases.sh [--seed] [--demo]
# ============================================================

set -e

echo "🔺 GENESIS - Data Bases Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"

SEED_DATA=false
DEMO_MODE=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --seed) SEED_DATA=true ;;
        --demo) DEMO_MODE=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# ============================================================
# 1. Verificar conexões
# ============================================================
echo -e "${GREEN}[1/4] Verificando conexões...${NC}"

MONGO_HOST="${MONGO_HOST:-192.168.1.48}"
REDIS_HOST="${REDIS_HOST:-192.168.1.48}"

# MongoDB
if command -v mongosh &> /dev/null; then
    if mongosh --host "$MONGO_HOST" --eval "db.adminCommand('ping')" --quiet 2>/dev/null; then
        echo "  ✅ MongoDB: $MONGO_HOST:27017"
    else
        echo "  ⚠️  MongoDB: não acessível"
    fi
else
    echo "  ⚠️  mongosh não instalado"
fi

# Redis
if command -v redis-cli &> /dev/null; then
    if redis-cli -h "$REDIS_HOST" ping 2>/dev/null | grep -q PONG; then
        echo "  ✅ Redis: $REDIS_HOST:6379"
    else
        echo "  ⚠️  Redis: não acessível"
    fi
else
    echo "  ⚠️  redis-cli não instalado"
fi

# ============================================================
# 2. Criar índices MongoDB
# ============================================================
echo -e "${GREEN}[2/4] Criando índices MongoDB...${NC}"

DB_NAME="guardian_prod"
[ "$DEMO_MODE" = true ] && DB_NAME="guardian_demo"

cat > /tmp/create_indexes.js << EOF
use('$DB_NAME');

// Users
db.users.createIndex({ "email": 1 }, { unique: true });
db.users.createIndex({ "organization_id": 1 });
db.users.createIndex({ "tier": 1 });

// Scans
db.scans.createIndex({ "job_id": 1 }, { unique: true });
db.scans.createIndex({ "user_id": 1, "started_at": -1 });
db.scans.createIndex({ "account_id": 1, "status": 1 });

// Findings
db.findings.createIndex({ "finding_id": 1 }, { unique: true });
db.findings.createIndex({ "job_id": 1 });
db.findings.createIndex({ "account_id": 1, "severity": 1 });
db.findings.createIndex({ "service": 1, "status": 1 });

// Resources
db.resources.createIndex({ "arn": 1 }, { unique: true });
db.resources.createIndex({ "service": 1, "account_id": 1 });

print("✅ Índices criados para " + "$DB_NAME");
EOF

if command -v mongosh &> /dev/null; then
    mongosh --host "$MONGO_HOST" --quiet < /tmp/create_indexes.js 2>/dev/null || echo "  ⚠️  Falha ao criar índices"
fi

# ============================================================
# 3. Seed dados (se habilitado)
# ============================================================
if [ "$SEED_DATA" = true ]; then
    echo -e "${GREEN}[3/4] Seeding dados...${NC}"

    if [ -f "$BASE_DIR/tests/mocks/seeders/seed_all.py" ]; then
        cd "$BASE_DIR/tests/mocks/seeders"
        python3 seed_all.py
    else
        echo "  ⚠️  Script de seed não encontrado"
    fi
else
    echo -e "${YELLOW}[3/4] Seed pulado (use --seed para ativar)${NC}"
fi

# ============================================================
# 4. Verificar collections
# ============================================================
echo -e "${GREEN}[4/4] Verificando collections...${NC}"

cat > /tmp/check_collections.js << EOF
use('$DB_NAME');
var collections = db.getCollectionNames();
print("Collections em $DB_NAME:");
collections.forEach(function(c) { print("  - " + c); });
EOF

if command -v mongosh &> /dev/null; then
    mongosh --host "$MONGO_HOST" --quiet < /tmp/check_collections.js 2>/dev/null || echo "  ⚠️  Não foi possível listar collections"
fi

# Cleanup
rm -f /tmp/create_indexes.js /tmp/check_collections.js

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Data Bases Setup Completo!${NC}"
echo "============================================================"
