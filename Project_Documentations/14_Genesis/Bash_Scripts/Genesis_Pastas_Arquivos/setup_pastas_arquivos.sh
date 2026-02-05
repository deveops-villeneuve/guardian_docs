#!/bin/bash
# ============================================================
# Genesis Pastas e Arquivos Setup
# ============================================================
# Cria a estrutura de pastas e arquivos do projeto
# Uso: ./setup_pastas_arquivos.sh [--full]
# ============================================================

set -e

echo "🔺 GENESIS - Pastas e Arquivos Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"

FULL_SETUP=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --full) FULL_SETUP=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# ============================================================
# 1. Estrutura src/
# ============================================================
echo -e "${GREEN}[1/4] Criando estrutura src/...${NC}"

mkdir -p "$BASE_DIR/src/"{api,guardian_agent,guardian_cli_go,mcp}
mkdir -p "$BASE_DIR/src/api/"{routes,services,middleware,core,tasks}
mkdir -p "$BASE_DIR/src/guardian_agent/"{scanner,ai_agent,core}
mkdir -p "$BASE_DIR/src/guardian_agent/scanner/"{compute,storage,security,identity,database,network}
mkdir -p "$BASE_DIR/src/guardian_cli_go/"{cmd,internal,config,bin}
mkdir -p "$BASE_DIR/src/guardian_cli_go/internal/"{auth,aws,resilience,governance,ui,engine}
mkdir -p "$BASE_DIR/src/mcp/"{logic,utils}

echo "  ✅ src/ estrutura criada"

# ============================================================
# 2. Estrutura tests/
# ============================================================
echo -e "${GREEN}[2/4] Criando estrutura tests/...${NC}"

mkdir -p "$BASE_DIR/tests/"{unit,integration,e2e,performance,security,stress}
mkdir -p "$BASE_DIR/tests/unit/src/"{api,guardian_agent,guardian_cli_go,mcp}
mkdir -p "$BASE_DIR/tests/mocks/"{prism,localstack,seeders}

echo "  ✅ tests/ estrutura criada"

# ============================================================
# 3. Estrutura Project_Documentations/
# ============================================================
echo -e "${GREEN}[3/4] Criando estrutura Project_Documentations/...${NC}"

mkdir -p "$BASE_DIR/Project_Documentations/"{01_Folders_Files_Maps_FFM,02_Testing,03_Architecture}
mkdir -p "$BASE_DIR/Project_Documentations/02_Testing/"{unit,integration,e2e,performance,security,stress,Mocks}
mkdir -p "$BASE_DIR/Project_Documentations/03_Architecture/"{api,cli,core,data,infrastructure,demo-tier,legacy}

echo "  ✅ Project_Documentations/ estrutura criada"

# ============================================================
# 4. Arquivos essenciais
# ============================================================
echo -e "${GREEN}[4/4] Verificando arquivos essenciais...${NC}"

ESSENTIAL_FILES=(
    "README.md"
    ".cursorrules"
    "pyproject.toml"
    ".gitignore"
)

for file in "${ESSENTIAL_FILES[@]}"; do
    if [ -f "$BASE_DIR/$file" ]; then
        echo "  ✅ $file"
    else
        echo "  ⚠️  $file não encontrado"
    fi
done

# ============================================================
# Estatísticas
# ============================================================
echo ""
echo "============================================================"
echo "📊 Estatísticas:"

DIRS=$(find "$BASE_DIR" -type d | wc -l)
FILES=$(find "$BASE_DIR" -type f -name "*.py" -o -name "*.go" -o -name "*.md" | wc -l)

echo "  - Diretórios: $DIRS"
echo "  - Arquivos (py/go/md): $FILES"

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Pastas e Arquivos Setup Completo!${NC}"
echo "============================================================"
