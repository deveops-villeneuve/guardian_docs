#!/bin/bash
# ============================================================
# Genesis Infrastructure Setup
# ============================================================
# Configura toda a infraestrutura do Guardian Agent
# Baseado em: /infrastructure (AWS, docker, kubernetes, podman, monitoring)
# Uso: ./setup_infrastructure.sh [--docker] [--podman] [--k8s] [--localstack]
# ============================================================

set -e

echo "🔺 GENESIS - Infrastructure Setup"
echo "============================================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

BASE_DIR="${BASE_DIR:-/home/villeneuve/Github/guardian_agent_enterprise}"
INFRA_DIR="$BASE_DIR/infrastructure"

# Flags
USE_DOCKER=false
USE_PODMAN=false
USE_K8S=false
USE_LOCALSTACK=false
SHOW_HELP=false

while [[ "$#" -gt 0 ]]; do
    case $1 in
        --docker) USE_DOCKER=true ;;
        --podman) USE_PODMAN=true ;;
        --k8s|--kubernetes) USE_K8S=true ;;
        --localstack) USE_LOCALSTACK=true ;;
        --help|-h) SHOW_HELP=true ;;
        *) echo "Unknown parameter: $1"; exit 1 ;;
    esac
    shift
done

if [ "$SHOW_HELP" = true ]; then
    echo "Uso: ./setup_infrastructure.sh [OPTIONS]"
    echo ""
    echo "Opções:"
    echo "  --docker      Configura ambiente Docker"
    echo "  --podman      Configura ambiente Podman"
    echo "  --k8s         Configura Kubernetes"
    echo "  --localstack  Configura LocalStack (Demo Tier)"
    exit 0
fi

# ============================================================
# 1. Verificar estrutura infrastructure/
# ============================================================
echo -e "${GREEN}[1/6] Verificando estrutura infrastructure/...${NC}"

INFRA_DIRS=(
    "AWS"
    "docker"
    "kubernetes"
    "podman"
    "monitoring"
    "Monitoring"
)

for dir in "${INFRA_DIRS[@]}"; do
    if [ -d "$INFRA_DIR/$dir" ]; then
        COUNT=$(find "$INFRA_DIR/$dir" -type f | wc -l)
        echo "  ✅ $dir/ ($COUNT arquivos)"
    else
        echo "  ⚠️  $dir/ não encontrado"
    fi
done

# ============================================================
# 2. Docker Setup
# ============================================================
if [ "$USE_DOCKER" = true ]; then
    echo ""
    echo -e "${GREEN}[2/6] Configurando Docker...${NC}"

    if command -v docker &> /dev/null; then
        echo "  ✅ Docker: $(docker --version | head -1)"

        # Verificar docker-compose files
        COMPOSE_FILES=(
            "$INFRA_DIR/docker/compose/docker-compose.yml"
            "$INFRA_DIR/docker/docker/docker-compose.ecs-fargate.yml"
            "$INFRA_DIR/docker/docker/docker-compose.e2e-override.yml"
        )

        for file in "${COMPOSE_FILES[@]}"; do
            if [ -f "$file" ]; then
                echo "  ✅ $(basename $file)"
            fi
        done

        # Scripts disponíveis
        if [ -f "$INFRA_DIR/docker/scripts/build.sh" ]; then
            echo "  📜 Scripts: build.sh, start.sh, stop.sh"
        fi
    else
        echo "  ❌ Docker não instalado"
    fi
else
    echo -e "${YELLOW}[2/6] Docker pulado (use --docker)${NC}"
fi

# ============================================================
# 3. Podman Setup
# ============================================================
if [ "$USE_PODMAN" = true ]; then
    echo ""
    echo -e "${GREEN}[3/6] Configurando Podman...${NC}"

    if command -v podman &> /dev/null; then
        echo "  ✅ Podman: $(podman --version)"

        # Verificar podman files
        if [ -d "$INFRA_DIR/podman" ]; then
            PODMAN_COUNT=$(find "$INFRA_DIR/podman" -type f | wc -l)
            echo "  ✅ podman/ ($PODMAN_COUNT arquivos)"
        fi

        # Verificar Containerfiles
        CONTAINERFILES=$(find "$INFRA_DIR/podman" -name "Containerfile*" 2>/dev/null | wc -l)
        echo "  📦 Containerfiles: $CONTAINERFILES"
    else
        echo "  ❌ Podman não instalado"
    fi
else
    echo -e "${YELLOW}[3/6] Podman pulado (use --podman)${NC}"
fi

# ============================================================
# 4. Kubernetes Setup
# ============================================================
if [ "$USE_K8S" = true ]; then
    echo ""
    echo -e "${GREEN}[4/6] Configurando Kubernetes...${NC}"

    if command -v kubectl &> /dev/null; then
        echo "  ✅ kubectl: $(kubectl version --client --short 2>/dev/null || kubectl version --client)"

        # Verificar manifests
        K8S_DIR="$INFRA_DIR/kubernetes/manifests"
        if [ -d "$K8S_DIR" ]; then
            echo "  📂 Manifests:"
            echo "     - namespace.yaml"
            echo "     - configmap.yaml"
            echo "     - secrets.yaml"

            DEPLOYMENTS=$(find "$K8S_DIR/deployments" -name "*.yaml" 2>/dev/null | wc -l)
            SERVICES=$(find "$K8S_DIR/services" -name "*.yaml" 2>/dev/null | wc -l)

            echo "     - Deployments: $DEPLOYMENTS"
            echo "     - Services: $SERVICES"
        fi

        # Scripts
        if [ -f "$INFRA_DIR/kubernetes/scripts/deploy.sh" ]; then
            echo "  📜 Scripts: deploy.sh, undeploy.sh"
        fi
    else
        echo "  ❌ kubectl não instalado"
    fi
else
    echo -e "${YELLOW}[4/6] Kubernetes pulado (use --k8s)${NC}"
fi

# ============================================================
# 5. LocalStack (Demo Tier)
# ============================================================
if [ "$USE_LOCALSTACK" = true ]; then
    echo ""
    echo -e "${GREEN}[5/6] Configurando LocalStack...${NC}"

    LOCALSTACK_DIR="$BASE_DIR/tests/mocks/localstack"

    if [ -f "$LOCALSTACK_DIR/docker-compose.localstack.yml" ]; then
        echo "  ✅ docker-compose.localstack.yml existe"
    else
        mkdir -p "$LOCALSTACK_DIR"
        cat > "$LOCALSTACK_DIR/docker-compose.localstack.yml" << 'EOF'
version: '3.8'
services:
  localstack:
    image: localstack/localstack:latest
    ports:
      - "4566:4566"
    environment:
      - SERVICES=s3,ec2,iam,lambda,sts,kms,secretsmanager,rds
      - DEBUG=1
      - DATA_DIR=/var/lib/localstack/data
    volumes:
      - "./init-aws.sh:/etc/localstack/init/ready.d/init-aws.sh"
      - "localstack-data:/var/lib/localstack"
    networks:
      - guardian-network

networks:
  guardian-network:
    driver: bridge

volumes:
  localstack-data:
EOF
        echo "  ✅ docker-compose.localstack.yml criado"
    fi

    if [ -f "$LOCALSTACK_DIR/init-aws.sh" ]; then
        echo "  ✅ init-aws.sh existe"
    fi
else
    echo -e "${YELLOW}[5/6] LocalStack pulado (use --localstack)${NC}"
fi

# ============================================================
# 6. AWS Infrastructure
# ============================================================
echo ""
echo -e "${GREEN}[6/6] Verificando AWS Infrastructure...${NC}"

AWS_DIR="$INFRA_DIR/AWS"

if [ -d "$AWS_DIR" ]; then
    echo "  📂 AWS/"
    for subdir in "$AWS_DIR"/*/; do
        if [ -d "$subdir" ]; then
            NAME=$(basename "$subdir")
            COUNT=$(find "$subdir" -type f | wc -l)
            echo "     - $NAME/ ($COUNT arquivos)"
        fi
    done
else
    echo "  ⚠️  AWS/ não encontrado"
fi

# ============================================================
# Resumo
# ============================================================
echo ""
echo "============================================================"
echo "📊 Resumo da Infraestrutura:"
echo "============================================================"

echo ""
echo "  Referência: $INFRA_DIR"
echo ""

TOTAL_FILES=$(find "$INFRA_DIR" -type f 2>/dev/null | wc -l)
YAML_FILES=$(find "$INFRA_DIR" -name "*.yaml" -o -name "*.yml" 2>/dev/null | wc -l)
SH_FILES=$(find "$INFRA_DIR" -name "*.sh" 2>/dev/null | wc -l)

echo "  Total de arquivos: $TOTAL_FILES"
echo "  Arquivos YAML:     $YAML_FILES"
echo "  Scripts Bash:      $SH_FILES"

echo ""
echo "============================================================"
echo -e "${GREEN}🔺 GENESIS Infrastructure Setup Completo!${NC}"
echo "============================================================"
