---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_0ad915_REPORTS_TROUBLESHOOTING"
original_path: "Project_Documentations/09_Guides/REPORTS_TROUBLESHOOTING.md"
migration_date: "2026-01-31"
---

# Reports Troubleshooting

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/REPORTS_TROUBLESHOOTING.md`*

---

# 📊 Troubleshooting - Relatórios Guardian Agent

## ❌ Problema: Arquivo Excel não gerado corretamente

### 🔍 **Diagnóstico**
O arquivo `data_analysis.xlsx` continha apenas:
```json
{"detail":"Excel generation requires openpyxl library"}
```

### 🛠️ **Causa Raiz**
O container da API não tinha as bibliotecas `reportlab` e `openpyxl` instaladas.

### ✅ **Soluções**

#### **Solução 1: Script Local (Recomendado)**
```bash
# Use o script generate_reports.py que já funciona
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise
source .venv/bin/activate
python generate_reports.py
```

#### **Solução 2: Instalar no Container**
```bash
# Instalar bibliotecas no container em execução
podman exec guardian-api-gateway-updated pip install reportlab openpyxl

# Reiniciar container para carregar bibliotecas
podman restart guardian-api-gateway-updated

# Testar novamente
curl -H "Authorization: Bearer local-api-key-1" \
  "http://localhost:8000/v1/reports/compliance-summary?account_id=846547320482&format=excel" \
  --output test.xlsx
```

#### **Solução 3: Rebuild Container (Definitiva)**
```bash
# Reconstruir container com dependências atualizadas
cd /home/villeneuve/aws_scanner/guardian_agent_enterprise

# Parar container atual
podman stop guardian-api-gateway-updated

# Rebuild (resolver problema de espaço se necessário)
podman build -t api_guardian_agent_enterprise:latest -f docker/Dockerfile.api .

# Iniciar novo container
podman run -d --name guardian-api-gateway-new \
  --network=host \
  -v $(pwd):/app:cached \
  -e PYTHONPATH=/app/src \
  api_guardian_agent_enterprise:latest \
  uvicorn api.gateway.main:app --host 0.0.0.0 --port 8000 --reload
```

### 🎯 **Verificação**
```bash
# Testar se bibliotecas estão disponíveis
podman exec guardian-api-gateway-updated python -c "
from reportlab.lib.pagesizes import A4
from openpyxl import Workbook
print('✅ Bibliotecas funcionando!')
"

# Testar endpoint
curl -H "Authorization: Bearer local-api-key-1" \
  "http://localhost:8000/v1/reports/compliance-summary?format=excel" \
  --output test.xlsx && file test.xlsx
```

### 📋 **Status Atual**
✅ **RESOLVIDO**: Arquivo `data_analysis.xlsx` agora é um Excel válido de 5,665 bytes
✅ **Script**: `generate_reports.py` funcionando perfeitamente
✅ **Dados**: Conectando com API real e gerando relatórios

---
**Data da Resolução**: 20 de Outubro de 2025
**Arquivo Corrigido**: `data_analysis.xlsx` - Microsoft Excel 2007+ (5,665 bytes)
