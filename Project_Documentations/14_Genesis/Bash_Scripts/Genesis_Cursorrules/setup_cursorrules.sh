#!/bin/bash
# ============================================================
# Genesis Cursorrules Setup
# ============================================================
# Configura as regras do Cursor/IDE para o projeto
# Uso: ./setup_cursorrules.sh
# ============================================================

set -e

echo "🔺 GENESIS - Cursorrules Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"

# ============================================================
# 1. Verificar .cursorrules existente
# ============================================================
echo -e "${GREEN}[1/3] Verificando .cursorrules...${NC}"

CURSORRULES="$BASE_DIR/.cursorrules"

if [ -f "$CURSORRULES" ]; then
    LINES=$(wc -l < "$CURSORRULES")
    RULES=$(grep -c "^## Rule" "$CURSORRULES" 2>/dev/null || echo "0")
    echo "  ✅ .cursorrules encontrado"
    echo "     - Linhas: $LINES"
    echo "     - Regras: $RULES"
else
    echo "  ⚠️  .cursorrules não encontrado"
    echo "  📝 Criando template..."

    cat > "$CURSORRULES" << 'EOF'
# Guardian Agent Enterprise - Cursor Rules

## Rule 1: Project Structure
Follow the established project structure as defined in PROJECT_STRUCTURE.md

## Rule 2: Python Style
Use Ruff for linting. Max line length: 88.

## Rule 3: Go Style
Follow Go conventions. Use gofmt.

## Rule 4: Testing
All new code requires tests. Follow ATDD methodology.

## Rule 5: Documentation
Update documentation when making changes.
EOF
fi

# ============================================================
# 2. Verificar .agent/workflows
# ============================================================
echo -e "${GREEN}[2/3] Verificando workflows...${NC}"

WORKFLOWS="$BASE_DIR/.agent/workflows"

if [ -d "$WORKFLOWS" ]; then
    WF_COUNT=$(find "$WORKFLOWS" -name "*.md" | wc -l)
    echo "  ✅ .agent/workflows encontrado ($WF_COUNT workflows)"
else
    mkdir -p "$WORKFLOWS"
    echo "  📁 .agent/workflows criado"
fi

# ============================================================
# 3. Criar workflow de exemplo
# ============================================================
echo -e "${GREEN}[3/3] Verificando workflow padrão...${NC}"

DEFAULT_WF="$WORKFLOWS/run-tests.md"

if [ ! -f "$DEFAULT_WF" ]; then
    cat > "$DEFAULT_WF" << 'EOF'
---
description: Run all tests
---

1. Run Python unit tests
// turbo
```bash
pytest tests/unit/ -v
```

2. Run Go tests
// turbo
```bash
cd src/guardian_cli_go && go test ./...
```

3. Check coverage
```bash
pytest tests/unit/ --cov=src --cov-report=term
```
EOF
    echo "  ✅ Workflow run-tests.md criado"
else
    echo "  ✅ run-tests.md já existe"
fi

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Cursorrules Setup Completo!${NC}"
echo "============================================================"
