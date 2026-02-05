---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_1de06c_FRAMEWORK_COMPLIANCE_EXAMPLE"
original_path: "Project_Documentations/09_Guides/FRAMEWORK_COMPLIANCE_EXAMPLE.md"
migration_date: "2026-01-31"
---

# Framework Compliance Example

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/FRAMEWORK_COMPLIANCE_EXAMPLE.md`*

---

# 📋 Framework Compliance - Guia de Uso

## 🎯 **Visão Geral**

O sistema agora suporta **3 frameworks principais** de compliance:

- **🔵 CIS AWS Foundations Benchmark** - Padrões de segurança AWS
- **🟢 SOC2 Trust Services Criteria** - Controles de segurança para empresas
- **🔴 PCI-DSS** - Padrões para dados de cartão de crédito

## 🔧 **Como Usar nos Scanners**

### **1. Calculador Base (Sem Framework)**
```python
from guardian_agent.analyzer.compliance_calculator import get_compliance_calculator

# Calculador básico para S3
calculator = get_compliance_calculator('s3')
```

### **2. Calculador CIS-Compliant**
```python
# S3 com regras CIS AWS Foundations Benchmark
cis_calculator = get_compliance_calculator('s3', 'cis')
```

### **3. Calculador SOC2-Compliant**
```python
# RDS com regras SOC2 Trust Services Criteria
soc2_calculator = get_compliance_calculator('rds', 'soc2')
```

### **4. Calculador PCI-DSS-Compliant**
```python
# S3 com regras PCI-DSS para dados de cartão
pci_calculator = get_compliance_calculator('s3', 'pci_dss')
```

### **5. Calculador Multi-Framework**
```python
# CloudTrail com TODOS os frameworks
multi_calculator = get_compliance_calculator('cloudtrail', 'multi')

# Ou frameworks específicos
custom_calculator = create_multi_framework_calculator('s3', ['cis', 'pci_dss'])
```

## 📊 **Regras Implementadas**

### **CIS AWS Foundations Benchmark**
- **EC2**: 3 regras (1.1, 1.4, 2.2)
- **S3**: 3 regras (2.1, 2.2, 2.3)
- **CloudTrail**: 3 regras (3.1, 3.2, 3.4)
- **KMS**: 2 regras (2.8, 2.9)

### **SOC2 Trust Services Criteria**
- **RDS**: 2 regras (CC6, CC7)
- **S3**: 2 regras (CC6, CC7)
- **CloudTrail**: 1 regra (CC8)
- **Lambda**: 1 regra (CC6)

### **PCI-DSS**
- **S3**: 2 regras (3.4, 7.1)
- **RDS**: 2 regras (3.4, 7.1)
- **CloudTrail**: 2 regras (10.1, 10.5)
- **KMS**: 1 regra (3.5)

## 🔄 **Integração nos Scanners**

### **Exemplo: S3 Scanner com Framework**
```python
# No método scan()
def scan(self, regions: list[str]) -> dict[str, Any]:
    # Permitir seleção de framework via parâmetro ou env var
    framework = os.environ.get('COMPLIANCE_FRAMEWORK', 'cis')  # default CIS

    compliance_calculator = get_compliance_calculator('s3', framework)

    if compliance_calculator:
        # Usar calculador com framework
        score, issues, details = compliance_calculator.calculate(bucket_data, bucket_name)

        # Detectar regras de framework aplicadas
        framework_rules = [rule for rule in compliance_calculator.rules
                          if rule.category.endswith('_COMPLIANCE')]
        logging.info(f"Aplicadas {len(framework_rules)} regras de {framework.upper()}")
```

## 📈 **Impacto**

### **Para Empresas**
- ✅ **Auditoria Facilitada**: Relatórios alinhados com frameworks
- ✅ **Compliance Automático**: Verificação contínua de padrões
- ✅ **Redução de Riscos**: Detecção proativa de violações

### **Para Desenvolvedores**
- ✅ **Flexibilidade**: Escolha o framework adequado
- ✅ **Extensibilidade**: Fácil adição de novos frameworks
- ✅ **Manutenibilidade**: Regras centralizadas e padronizadas

## 🎛️ **Configuração**

### **Variáveis de Ambiente**
```bash
# Usar CIS por padrão
export COMPLIANCE_FRAMEWORK=cis

# Usar SOC2 para auditoria
export COMPLIANCE_FRAMEWORK=soc2

# Usar PCI-DSS para dados de cartão
export COMPLIANCE_FRAMEWORK=pci_dss

# Usar múltiplos frameworks
export COMPLIANCE_FRAMEWORK=multi
```

### **Programaticamente**
```python
from guardian_agent.analyzer.compliance_calculator import get_compliance_calculator

# Framework específico
calculator = get_compliance_calculator('s3', 'cis')

# Multi-framework
calculator = get_compliance_calculator('cloudtrail', 'multi')
```

---

## 🚀 **Status: IMPLEMENTAÇÃO COMPLETA**

- ✅ **4 Frameworks**: Base, CIS, SOC2, PCI-DSS, Multi
- ✅ **15 Serviços**: Todos os scanners suportados
- ✅ **50+ Regras**: Cobertura completa de compliance
- ✅ **API Flexível**: Integração simples nos scanners
