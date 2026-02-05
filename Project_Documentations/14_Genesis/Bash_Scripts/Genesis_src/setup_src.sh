#!/bin/bash
# ============================================================
# Genesis Source Code Setup
# ============================================================
# Configura o código fonte do Guardian Agent
# Uso: ./setup_src.sh [--install-deps]
# ============================================================

set -e

echo "🔺 GENESIS - Source Code Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"

INSTALL_DEPS=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --install-deps) INSTALL_DEPS=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# ============================================================
# 1. Verificar estrutura src/
# ============================================================
echo -e "${GREEN}[1/5] Verificando estrutura src/...${NC}"

SRC_DIRS=(
    "api"
    "guardian_agent"
    "guardian_cli_go"
    "mcp"
)

for dir in "${SRC_DIRS[@]}"; do
    if [ -d "$BASE_DIR/src/$dir" ]; then
        echo "  ✅ src/$dir"
    else
        echo "  ❌ src/$dir não encontrado"
    fi
done

# ============================================================
# 2. Python dependencies
# ============================================================
echo -e "${GREEN}[2/5] Verificando Python...${NC}"

if [ "$INSTALL_DEPS" = true ]; then
    echo "  📦 Instalando dependências Python..."
    cd "$BASE_DIR"

    if [ -f "pyproject.toml" ]; then
        poetry install 2>/dev/null || pip install -e . 2>/dev/null || echo "  ⚠️  Falha na instalação"
    elif [ -f "requirements.txt" ]; then
        pip install -r requirements.txt
    fi
else
    echo "  ⏭️  Pulando instalação (use --install-deps)"
fi

# ============================================================
# 3. Go dependencies
# ============================================================
echo -e "${GREEN}[3/5] Verificando Go...${NC}"

GO_CLI="$BASE_DIR/src/guardian_cli_go"

if [ -d "$GO_CLI" ]; then
    if [ "$INSTALL_DEPS" = true ]; then
        echo "  📦 Baixando módulos Go..."
        cd "$GO_CLI"
        go mod download 2>/dev/null || echo "  ⚠️  Falha no go mod download"
    fi

    # Verificar go.mod
    if [ -f "$GO_CLI/go.mod" ]; then
        echo "  ✅ go.mod encontrado"
    else
        echo "  ❌ go.mod não encontrado"
    fi
fi

# ============================================================
# 4. Build Go CLI
# ============================================================
echo -e "${GREEN}[4/5] Verificando build Go CLI...${NC}"

if [ -f "$GO_CLI/build_all.sh" ]; then
    echo "  ✅ build_all.sh disponível"

    if [ -f "$GO_CLI/bin/guardian-cli-linux-amd64" ]; then
        echo "  ✅ Binários compilados encontrados"
    else
        echo "  ⚠️  Binários não compilados (execute build_all.sh)"
    fi
else
    echo "  ❌ build_all.sh não encontrado"
fi

# ============================================================
# 5. Verificar MCP
# ============================================================
echo -e "${GREEN}[5/5] Verificando MCP Server...${NC}"

MCP_DIR="$BASE_DIR/src/mcp"

if [ -d "$MCP_DIR" ]; then
    echo "  ✅ src/mcp"

    if [ -f "$MCP_DIR/server.py" ] || [ -f "$MCP_DIR/main.py" ]; then
        echo "  ✅ MCP entry point encontrado"
    fi
else
    echo "  ❌ src/mcp não encontrado"
fi

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Source Code Setup Completo!${NC}"
echo "============================================================"
