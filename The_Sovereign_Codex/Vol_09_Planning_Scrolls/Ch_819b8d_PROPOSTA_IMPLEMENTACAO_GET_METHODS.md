---
codex: Guardian Agent Enterprise
volume: "Vol_09_Planning_Scrolls"
volume_title: "Pergaminhos de Planejamento"
chapter_id: "Ch_819b8d_PROPOSTA_IMPLEMENTACAO_GET_METHODS"
original_path: "Project_Documentations/10_Planning/PROPOSTA_IMPLEMENTACAO_GET_METHODS.md"
migration_date: "2026-01-31"
---

# Proposta Implementacao Get Methods

> *From 📜 Pergaminhos de Planejamento | Source: `Project_Documentations/10_Planning/PROPOSTA_IMPLEMENTACAO_GET_METHODS.md`*

---

# 🎯 PROPOSTA: Implementar Métodos GET_* no EC2 Scanner

**Estratégia**: Combinar `describe_*` (descoberta) + `get_*` (aprofundamento)

---

## 📊 Resumo Executivo

**Status Atual**: 147 métodos `describe_*` implementados (94.2% cobertura)
**Proposta**: Adicionar 5-7 métodos `get_*` para aprofundamento seletivo
**Custo**: ~65 chamadas API adicionais (~44% aumento)
**Benefício**: Scanner enterprise-grade com foco em segurança e compliance

---

## 🎯 Métodos GET_* Propostos

### TIER 1: Configurações Globais (5 métodos) 🔥🔥🔥

**Custo**: ~13 chamadas API (1x por região + 1x por conta)

| # | Método | Quando | Criticidade | Uso |
|---|--------|--------|-------------|-----|
| 1 | `get_ebs_encryption_by_default` | 1x/região | 🔥🔥🔥 | Compliance: encryption habilitado? |
| 2 | `get_ebs_default_kms_key_id` | 1x/região | 🔥🔥🔥 | Auditoria: qual KMS key? |
| 3 | `get_snapshot_block_public_access_state` | 1x/região | 🔥🔥🔥 | Security: snapshots públicos? |
| 4 | `get_serial_console_access_status` | 1x/conta | 🔥🔥 | Auditoria: console access? |
| 5 | `get_default_credit_specification` | 1x/região | 🔥 | Cost: CPU credits default |

### TIER 2: Aprofundamento Condicional (2 métodos) 🔥🔥

**Custo**: ~52 chamadas API (somente quando necessário)

| # | Método | Quando | Criticidade | Uso |
|---|--------|--------|-------------|-----|
| 6 | `get_managed_prefix_list_entries` | Por prefix list | 🔥🔥 | Ver CIDRs dentro de prefix lists |
| 7 | `get_console_output` | Instâncias com problema | 🔥🔥 | Diagnóstico de boot failures |

---

## 💡 Exemplos de Valor Agregado

### 1. Detecção de Risco de Compliance

**Antes (apenas describe_*):**
```json
{
  "volumes": [
    {"VolumeId": "vol-123", "Encrypted": false}
  ]
}
```
Você vê volumes não criptografados, mas não sabe se a conta está configurada corretamente.

**Depois (com get_*):**
```json
{
  "ebs_encryption_by_default": {"Enabled": false},
  "volumes": [
    {"VolumeId": "vol-123", "Encrypted": false}
  ]
}
```
✅ Agora você detecta que **encryption-by-default está DESABILITADO** - risco de compliance!

---

### 2. Troubleshooting Automático

**Antes:**
- Você vê que uma instância está "impaired"
- Precisa manualmente buscar o console output
- Perda de tempo

**Depois:**
```json
{
  "instances": [
    {
      "InstanceId": "i-abc123",
      "State": "running",
      "StatusChecks": {"SystemStatus": "impaired"},
      "ConsoleOutput": "Windows failed to start... [kernel panic]"
    }
  ]
}
```
✅ Console output já capturado automaticamente para instâncias com problema!

---

### 3. Auditoria de Security Groups

**Antes:**
```json
{
  "security_groups": [
    {
      "GroupId": "sg-123",
      "IpPermissions": [
        {"PrefixListIds": [{"PrefixListId": "pl-xyz"}]}
      ]
    }
  ]
}
```
Você vê que um prefix list está sendo usado, mas não sabe quais CIDRs estão dentro.

**Depois:**
```json
{
  "managed_prefix_lists": [
    {
      "PrefixListId": "pl-xyz",
      "PrefixListName": "CloudFront",
      "Entries": [
        {"Cidr": "13.32.0.0/15"},
        {"Cidr": "52.84.0.0/15"}
      ]
    }
  ]
}
```
✅ Agora você vê exatamente quais IPs estão permitidos!

---

## 📊 Análise de Custo

### Conta Típica (3 regiões, 100 instâncias, 50 prefix lists)

| Categoria | Chamadas | Justificativa |
|-----------|----------|---------------|
| **TIER 1** | 13 | 5 métodos × 3 regiões (exceto serial console = 1x) |
| **TIER 2** | 52 | 50 prefix lists + 2 instâncias com problema |
| **TOTAL** | **65** | Aumento de ~44% nas chamadas API |

**Comparação:**
- Métodos `describe_*` já implementados: ~147 métodos
- Adição de `get_*`: +65 chamadas (~44% aumento)
- **Benefício**: Salto qualitativo em segurança e compliance

---

## ✅ Benefícios da Implementação

### 1. Segurança & Compliance 🔐
- ✅ Detectar encryption-by-default desabilitado
- ✅ Auditar KMS keys em uso
- ✅ Prevenir data leaks (snapshots públicos)
- ✅ Monitorar acesso via serial console

### 2. Troubleshooting Proativo 🔧
- ✅ Capturar console output automaticamente
- ✅ Diagnóstico imediato de boot failures
- ✅ Não desperdiçar API calls em instâncias saudáveis

### 3. Visibilidade Aprofundada 🔍
- ✅ Ver CIDRs dentro de prefix lists
- ✅ Entender configurações globais da conta
- ✅ Dados críticos para auditoria de security groups

### 4. Custo Controlado 💰
- ✅ Apenas ~65 chamadas adicionais
- ✅ Implementação condicional (só quando necessário)
- ✅ ROI alto: 44% custo para 10x valor

---

## 🏗️ Estrutura de Implementação

### FASE 45: Global Security Configuration
```python
# Executado 1x por região no início do scan_region
ec2_data = {
    # ... campos existentes ...

    # FASE 45: GET_* Methods - Global Config
    "ebs_encryption_by_default": {},
    "ebs_default_kms_key_id": {},
    "snapshot_block_public_access_state": {},
    "serial_console_access_status": {},  # 1x por conta
    "default_credit_specification": {},
}
```

### FASE 46: Conditional Deep Dive
```python
# Executado dentro dos loops, condicionalmente

# Para prefix lists (DENTRO do loop de managed_prefix_lists)
for prefix_list in managed_prefix_lists:
    entries = get_managed_prefix_list_entries(prefix_list_id)
    prefix_list["Entries"] = entries

# Para instâncias com problema (DENTRO do loop de instances)
for instance in instances:
    if instance_has_problem(instance):
        console_output = get_console_output(instance_id)
        instance["ConsoleOutput"] = console_output
```

---

## 🎯 Recomendação Final

### ✅ SIM, DEVEMOS IMPLEMENTAR!

**Por quê?**

1. **Alinhamento com Best Practices**: Combinar `describe_*` + `get_*` é a abordagem correta
2. **ROI Excelente**: 44% de custo para 10x de valor em segurança
3. **Compliance Enterprise**: Detectar problemas de configuração globais
4. **Troubleshooting Automático**: Diagnóstico proativo de problemas

**Quando?**

- **Análise 11** (próxima): Implementar TIER 1 (5 métodos críticos)
- **Análise 12** (depois): Implementar TIER 2 (2 métodos condicionais)

**Impacto no Scanner:**

```
ANTES: Scanner de inventário (94.2% cobertura)
DEPOIS: Scanner enterprise-grade com security & compliance
```

---

## 📝 Próximos Passos

Se você aprovar, posso implementar:

1. ✅ **FASE 45**: 5 métodos `get_*` de configuração global
2. ✅ **FASE 46**: 2 métodos `get_*` condicionais
3. ✅ Adicionar campos no `ec2_data` dictionary
4. ✅ Adicionar logging apropriado
5. ✅ Documentar o uso no MongoDB

**Tempo estimado**: 20-30 minutos de implementação

---

**Decisão**: Implementar agora? 🚀
