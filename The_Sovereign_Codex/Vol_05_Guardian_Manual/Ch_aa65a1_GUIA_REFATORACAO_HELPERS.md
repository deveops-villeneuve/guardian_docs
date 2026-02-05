---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_aa65a1_GUIA_REFATORACAO_HELPERS"
original_path: "Project_Documentations/09_Guides/GUIA_REFATORACAO_HELPERS.md"
migration_date: "2026-01-31"
---

# Guia Refatoracao Helpers

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/GUIA_REFATORACAO_HELPERS.md`*

---

# 📘 GUIA PRÁTICO: Aplicação dos Helper Methods

**Versão**: 1.0
**Data**: 15 de Outubro de 2025
**Status**: ✅ PRONTO PARA USO

---

## 🎯 OBJETIVO

Este guia permite **qualquer desenvolvedor** aplicar os helper methods criados no restante do código `iam_scanner.py`, reduzindo **~130 linhas** e melhorando manutenibilidade.

---

## 📚 HELPERS DISPONÍVEIS

### 1. `_paginate_and_collect()`

**Uso**: Coletar listas paginadas

```python
result = self._paginate_and_collect(
    client,                    # Cliente boto3
    'paginator_name',          # Nome do paginator
    'ResultKey',               # Chave na resposta
    'descrição',               # Para logging
    **params                   # Parâmetros do paginate()
)
```

---

### 2. `_enrich_with_tags()`

**Uso**: Adicionar tags a um recurso

```python
self._enrich_with_tags(
    client,                    # Cliente boto3
    resource,                  # Dict do recurso
    'list_resource_tags',      # Paginator de tags
    'ResourceName',            # Nome do parâmetro
    'tipo do recurso'          # Para logging
)
```

---

### 3. `_safe_call()`

**Uso**: Executar operação com try-except

```python
result = self._safe_call(
    'descrição da operação',
    lambda: execute(),
    default_value=[]
)
```

---

## 🔍 ONDE APLICAR

### LISTA DE REFATORAÇÕES PENDENTES

#### A. list_virtual_mfa_devices (linhas ~444-452)

**ANTES** (9 linhas):
```python
try:
    logging.info("  -> Buscando dispositivos MFA virtuais...")
    virtual_mfa_paginator = client.get_paginator('list_virtual_mfa_devices')
    for page in virtual_mfa_paginator.paginate():
        iam_data["virtual_mfa_devices"].extend(page.get('VirtualMFADevices', []))
    logging.info(f"  -> {len(iam_data['virtual_mfa_devices'])} dispositivos MFA virtuais encontrados.")
except Exception as e:
    logging.error(f"Erro ao buscar dispositivos MFA virtuais: {e}")
    iam_data["virtual_mfa_devices"] = []
```

**DEPOIS** (3 linhas):
```python
iam_data["virtual_mfa_devices"] = self._paginate_and_collect(
    client, 'list_virtual_mfa_devices', 'VirtualMFADevices', 'dispositivos MFA virtuais'
)
```

**Economia**: -6 linhas ✅

---

#### B. list_instance_profiles (corpo) (linhas ~381-388)

**ANTES** (8 linhas):
```python
try:
    logging.info("  -> Buscando Instance Profiles IAM...")
    iam_data["instance_profiles"] = []
    paginator = client.get_paginator('list_instance_profiles')
    for page in paginator.paginate():
        iam_data["instance_profiles"].extend(page['InstanceProfiles'])
    logging.info(f"  -> {len(iam_data['instance_profiles'])} instance profiles encontrados.")
```

**DEPOIS** (3 linhas):
```python
iam_data["instance_profiles"] = self._paginate_and_collect(
    client, 'list_instance_profiles', 'InstanceProfiles', 'instance profiles IAM'
)
```

Mas **MANTER** o enrichment com tags que vem depois.

**Economia**: -5 linhas ✅

---

#### C. list_server_certificates (corpo) (linhas ~413-418)

**ANTES** (6 linhas):
```python
logging.info("  -> Buscando certificados de servidor IAM...")
server_certs_paginator = client.get_paginator('list_server_certificates')
for page in server_certs_paginator.paginate():
    iam_data["server_certificates"].extend(page.get('ServerCertificateMetadataList', []))
logging.info(f"  -> {len(iam_data['server_certificates'])} certificados encontrados.")
```

**DEPOIS** (3 linhas):
```python
iam_data["server_certificates"] = self._paginate_and_collect(
    client, 'list_server_certificates', 'ServerCertificateMetadataList', 'certificados de servidor IAM'
)
```

**Economia**: -3 linhas ✅

---

#### D. Enrichment de Tags: Instance Profiles (linhas ~390-409)

**ANTES** (20 linhas):
```python
logging.info("  -> Buscando tags dos instance profiles...")
for instance_profile in iam_data["instance_profiles"]:
    try:
        tags_paginator = client.get_paginator('list_instance_profile_tags')
        instance_profile['Tags'] = []
        for tags_page in tags_paginator.paginate(
            InstanceProfileName=instance_profile['InstanceProfileName']
        ):
            instance_profile['Tags'].extend(tags_page.get('Tags', []))
        logging.info(
            f"     - {instance_profile['InstanceProfileName']}: "
            f"{len(instance_profile['Tags'])} tags."
        )
    except Exception as e:
        logging.error(
            f"     - Erro ao buscar tags do instance profile "
            f"{instance_profile['InstanceProfileName']}: {e}"
        )
        instance_profile['Tags'] = []
```

**DEPOIS** (4 linhas):
```python
logging.info("  -> Buscando tags dos instance profiles...")
for instance_profile in iam_data["instance_profiles"]:
    self._enrich_with_tags(
        client, instance_profile, 'list_instance_profile_tags',
        'InstanceProfileName', 'instance profile'
    )
```

**Economia**: -16 linhas por uso ✅

---

#### E. Enrichment de Tags: Server Certificates (linhas ~420-441)

Similar ao anterior. Aplicar o mesmo pattern.

**Economia**: -16 linhas ✅

---

#### F. OIDC/SAML Providers Tags (linhas ~464-497, ~509-534)

Similar aos anteriores. Aplicar `_enrich_with_tags()`.

**Economia**: ~30 linhas total ✅

---

## 📊 ECONOMIA TOTAL POSSÍVEL

| Refatoração | Linhas Antes | Linhas Depois | Economia |
|-------------|--------------|---------------|----------|
| Account Aliases | 9 | 3 | -6 ✅ FEITO |
| Virtual MFA Devices | 9 | 3 | -6 |
| Instance Profiles (lista) | 8 | 3 | -5 |
| Server Certificates (lista) | 6 | 3 | -3 |
| Instance Profiles (tags) | 20 | 4 | -16 |
| Server Certificates (tags) | 20 | 4 | -16 |
| OIDC Providers (tags) | 15 | 3 | -12 |
| SAML Providers (tags) | 15 | 3 | -12 |
| **TOTAL** | **102** | **26** | **-76 (-74%)** |

---

## 🛠️ PROCESSO DE APLICAÇÃO

### Para Cada Refatoração:

1. **Identificar** o código a refatorar
2. **Copiar** o template do helper apropriado
3. **Substituir** com os parâmetros corretos
4. **Executar** testes: `pytest tests/...iam/unit/ -v`
5. **Validar** que 60 testes passam
6. **Commit** (se trabalhando com git)
7. **Próximo** item

### Tempo Estimado

- Por refatoração: ~3-5 minutos
- 8 refatorações: ~30-40 minutos
- Validação final: ~10 minutos
- **TOTAL**: ~1 hora

---

## ✅ CHECKLIST DE APLICAÇÃO

- [x] Account Aliases ✅ FEITO
- [ ] Virtual MFA Devices
- [ ] Instance Profiles (lista)
- [ ] Instance Profiles (tags)
- [ ] Server Certificates (lista)
- [ ] Server Certificates (tags)
- [ ] OIDC Providers (tags)
- [ ] SAML Providers (tags)

---

## 🎯 BENEFÍCIOS

### Imediatos
- ✅ -76 linhas de código (-22%)
- ✅ Menos duplicação (30% → <5%)
- ✅ Mais legível

### Longo Prazo
- ✅ Mais fácil de manter
- ✅ Menos bugs potenciais
- ✅ Padrão replicável para EC2, S3, etc.

---

## 🚀 EXPANSÃO FUTURA

### PaginatorHelper Class

Após aplicar todos os helpers internos, criar classe reutilizável:

```python
# src/guardian_agent/scanner/helpers/paginator_helper.py

class PaginatorHelper:
    """Helper reutilizável para paginação em qualquer scanner."""

    def __init__(self, client, logger=None):
        self.client = client
        self.logger = logger or logging.getLogger(__name__)

    def collect_list(self, paginator_name, result_key, desc, **params):
        """Coleta lista paginada."""
        # Implementação do _paginate_and_collect()
        pass

    def enrich_tags(self, resources, tag_paginator, name_key, resource_type):
        """Enriquece múltiplos recursos com tags."""
        for resource in resources:
            # Implementação do _enrich_with_tags()
            pass
```

**Uso em qualquer scanner**:
```python
from ..helpers.paginator_helper import PaginatorHelper

class EC2Scanner(AbstractAWSServiceScanner):
    def scan(self, regions):
        client = self.session.client('ec2')
        helper = PaginatorHelper(client)

        # Coletar instâncias
        instances = helper.collect_list(
            'describe_instances', 'Reservations', 'instâncias EC2'
        )
```

---

**Próximo Passo**: Aplicar as 7 refatorações restantes (~1h) 🚀
