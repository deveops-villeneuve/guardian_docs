#!/bin/bash
# ============================================================
# Genesis Pirâmide de Testes Setup
# ============================================================
# Configura a estrutura da pirâmide de testes
# Uso: ./setup_piramide_tests.sh [--run-unit] [--run-all]
# ============================================================

set -e

echo "🔺 GENESIS - Pirâmide de Testes Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"

RUN_UNIT=false
RUN_ALL=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --run-unit) RUN_UNIT=true ;;
        --run-all) RUN_ALL=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# ============================================================
# 1. Verificar estrutura de testes
# ============================================================
echo -e "${GREEN}[1/5] Verificando estrutura de testes...${NC}"

TEST_LAYERS=(
    "unit:60-70%:tests/unit"
    "integration:20-30%:tests/integration"
    "e2e:5-10%:tests/e2e"
    "performance::tests/performance"
    "security::tests/security"
    "stress::tests/stress"
)

echo ""
echo "  📊 PIRÂMIDE DE TESTES:"
echo ""
echo "                 ┌────────────┐"
echo "                 │    E2E     │ ← Poucos"
echo "                 ├────────────┤"
echo "                 │ Integration│"
echo "                 ├────────────┤"
echo "                 │    Unit    │ ← Muitos"
echo "                 └────────────┘"
echo ""

for layer in "${TEST_LAYERS[@]}"; do
    IFS=':' read -r name target path <<< "$layer"

    if [ -d "$BASE_DIR/$path" ]; then
        COUNT=$(find "$BASE_DIR/$path" -name "test_*.py" -o -name "*_test.go" 2>/dev/null | wc -l)
        echo "  ✅ $name: $COUNT arquivos de teste"
    else
        echo "  ❌ $name: diretório não encontrado"
    fi
done

# ============================================================
# 2. Verificar pytest
# ============================================================
echo ""
echo -e "${GREEN}[2/5] Verificando pytest...${NC}"

if python3 -c "import pytest" 2>/dev/null; then
    echo "  ✅ pytest instalado"
else
    echo "  ⚠️  pytest não encontrado"
fi

# ============================================================
# 3. Criar pytest.ini se não existir
# ============================================================
echo -e "${GREEN}[3/5] Verificando pytest.ini...${NC}"

PYTEST_INI="$BASE_DIR/pytest.ini"

if [ ! -f "$PYTEST_INI" ]; then
    cat > "$PYTEST_INI" << 'EOF'
[pytest]
testpaths = tests
python_files = test_*.py
python_classes = Test*
python_functions = test_*
addopts = -v --tb=short
markers =
    unit: Unit tests
    integration: Integration tests
    e2e: End-to-end tests
    slow: Slow tests
EOF
    echo "  ✅ pytest.ini criado"
else
    echo "  ✅ pytest.ini existe"
fi

# ============================================================
# 4. Executar testes (se solicitado)
# ============================================================
if [ "$RUN_UNIT" = true ]; then
    echo ""
    echo -e "${GREEN}[4/5] Executando testes unitários...${NC}"
    cd "$BASE_DIR"
    pytest tests/unit/ -v --tb=short 2>/dev/null || echo "  ⚠️  Alguns testes falharam"
else
    echo -e "${YELLOW}[4/5] Execução de testes pulada (use --run-unit)${NC}"
fi

if [ "$RUN_ALL" = true ]; then
    echo ""
    echo -e "${GREEN}[4b/5] Executando todos os testes...${NC}"
    cd "$BASE_DIR"
    pytest tests/ -v --tb=short 2>/dev/null || echo "  ⚠️  Alguns testes falharam"
fi

# ============================================================
# 5. Estatísticas
# ============================================================
echo ""
echo -e "${GREEN}[5/5] Estatísticas de testes...${NC}"

UNIT_COUNT=$(find "$BASE_DIR/tests/unit" -name "test_*.py" 2>/dev/null | wc -l)
INT_COUNT=$(find "$BASE_DIR/tests/integration" -name "test_*.py" 2>/dev/null | wc -l)
E2E_COUNT=$(find "$BASE_DIR/tests/e2e" -name "test_*.py" 2>/dev/null | wc -l)
GO_COUNT=$(find "$BASE_DIR/src/guardian_cli_go" -name "*_test.go" 2>/dev/null | wc -l)

echo ""
echo "  📊 Contagem de Arquivos de Teste:"
echo "  ─────────────────────────────────"
echo "  Unit:        $UNIT_COUNT"
echo "  Integration: $INT_COUNT"
echo "  E2E:         $E2E_COUNT"
echo "  Go:          $GO_COUNT"
echo "  ─────────────────────────────────"
echo "  Total:       $((UNIT_COUNT + INT_COUNT + E2E_COUNT + GO_COUNT))"

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Pirâmide de Testes Setup Completo!${NC}"
echo "============================================================"
