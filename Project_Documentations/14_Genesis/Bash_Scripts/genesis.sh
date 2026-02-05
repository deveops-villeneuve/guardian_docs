#!/bin/bash
# ============================================================
# Genesis Master Script
# ============================================================
# Orquestra todos os scripts Genesis na ordem correta
# Uso: ./genesis.sh [--full]
# ============================================================

set -e

echo ""
echo "🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺"
echo "   GENESIS - Guardian Agent Enterprise Setup"
echo "🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASE_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"

export BASE_DIR

FULL_MODE=false
while [[ "$#" -gt 0 ]]; do
    case $1 in
        --full) FULL_MODE=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

# ============================================================
# Ordem de Execução (Sequência Correta)
# ============================================================
# 1. Pastas e Arquivos (estrutura base)
# 2. Infrastructure (containers, LocalStack)
# 3. Data Bases (MongoDB, Redis, Postgres)
# 4. Source Code (dependências)
# 5. Cursorrules (configuração IDE)
# 6. Pirâmide de Testes (validação)
# ============================================================

echo "📋 Ordem de Execução:"
echo "   1. Pastas e Arquivos"
echo "   2. Infrastructure"
echo "   3. Data Bases"
echo "   4. Source Code"
echo "   5. Cursorrules"
echo "   6. Pirâmide de Testes"
echo ""

# 1. Pastas e Arquivos
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
bash "$SCRIPT_DIR/Genesis_Pastas_Arquivos/setup_pastas_arquivos.sh"
echo ""

# 2. Infrastructure
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ "$FULL_MODE" = true ]; then
    bash "$SCRIPT_DIR/Genesis_Infrastructure/setup_infrastructure.sh" --localstack --podman
else
    bash "$SCRIPT_DIR/Genesis_Infrastructure/setup_infrastructure.sh"
fi
echo ""

# 3. Data Bases
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ "$FULL_MODE" = true ]; then
    bash "$SCRIPT_DIR/Genesis_Data_Bases/setup_databases.sh" --seed
else
    bash "$SCRIPT_DIR/Genesis_Data_Bases/setup_databases.sh"
fi
echo ""

# 4. Source Code
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ "$FULL_MODE" = true ]; then
    bash "$SCRIPT_DIR/Genesis_src/setup_src.sh" --install-deps
else
    bash "$SCRIPT_DIR/Genesis_src/setup_src.sh"
fi
echo ""

# 5. Cursorrules
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
bash "$SCRIPT_DIR/Genesis_Cursorrules/setup_cursorrules.sh"
echo ""

# 6. Pirâmide de Testes
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ "$FULL_MODE" = true ]; then
    bash "$SCRIPT_DIR/Genesis_Piramide_Tests/setup_piramide_tests.sh" --run-unit
else
    bash "$SCRIPT_DIR/Genesis_Piramide_Tests/setup_piramide_tests.sh"
fi
echo ""

# ============================================================
echo "🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺"
echo "   GENESIS COMPLETO!"
echo "🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺🔺"
