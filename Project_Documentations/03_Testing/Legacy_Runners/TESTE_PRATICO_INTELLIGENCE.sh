#!/bin/bash
################################################################################
# TESTE PRÁTICO: Ver a Intelligence do Guardian Agent em Ação
#
# Este script executa o Guardian Agent e demonstra como ele gera
# INTELLIGENCE (não apenas dados), seguindo o padrão do exemplo de
# volumes órfãos + encryption status.
#
# Data: 17 de Outubro de 2025
# Nível: 4 - Enterprise-Grade
################################################################################

echo "════════════════════════════════════════════════════════════════════════════"
echo "        🎯 TESTE PRÁTICO: Intelligence do Guardian Agent"
echo "════════════════════════════════════════════════════════════════════════════"
echo ""
echo "Este teste demonstra como o Guardian Agent implementa o padrão:"
echo "  describe_* (rede de pesca) + get_* (microscópio) = INTELLIGENCE"
echo ""
echo "Baseado no exemplo de volumes órfãos que você compartilhou!"
echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo ""

echo "📡 FASE 1: Executando Guardian Agent Scanner..."
echo ""

# Executar o scanner
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise
poetry run python -m guardian_agent.main

echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo "        ✅ SCAN COMPLETO - Verifique o output acima"
echo "════════════════════════════════════════════════════════════════════════════"
echo ""
echo "🔍 O que observar no output (seguindo o padrão do exemplo):"
echo ""
echo "1. CONFIGURAÇÕES GLOBAIS (get_* methods):"
echo "   -> [GET] Verificando configurações globais de segurança..."
echo "   -> EBS encryption by default: ATIVADO/DESATIVADO"
echo "   -> Snapshot block public access: block-all-sharing/unblocked"
echo ""
echo "2. DESCOBERTA DE RECURSOS (describe_* methods):"
echo "   -> Buscando volumes EBS em <região>..."
echo "   -> X volumes EBS em <região> encontrados."
echo ""
echo "3. ENRIQUECIMENTO (get_* condicionais):"
echo "   -> [GET] X CIDRs para prefix list pl-..."
echo "   -> [GET] Console output capturado para i-..."
echo ""
echo "4. INTELLIGENCE NO RESUMO:"
echo "   === Configurações Globais de Segurança (GET_*) ==="
echo "   EBS Encryption By Default: ATIVADO ✅ / DESATIVADO ⚠️"
echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo ""
echo "📊 PRÓXIMO PASSO: Verificar dados no MongoDB"
echo ""
echo "Execute:"
echo ""
echo "  mongosh"
echo "  use guardian_agent"
echo "  db.accounts.findOne("
echo "    {\"account_id\": \"846547320482\"},"
echo "    {"
echo "      \"services.ec2.ebs_encryption_by_default\": 1,"
echo "      \"services.ec2.volumes\": 1"
echo "    }"
echo "  )"
echo ""
echo "Você verá a CORRELAÇÃO entre:"
echo "  • Configuração global (get_ebs_encryption_by_default)"
echo "  • Recursos individuais (describe_volumes)"
echo ""
echo "Igual ao exemplo de volumes órfãos, mas em escala enterprise!"
echo ""
echo "════════════════════════════════════════════════════════════════════════════"
echo "        🏆 GUARDIAN AGENT: NÍVEL 4 ENTERPRISE-GRADE"
echo "          describe_* + get_* = INTELLIGENCE"
echo "════════════════════════════════════════════════════════════════════════════"
