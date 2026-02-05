---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_befac5_ONDE_SAO_ARMAZENADOS_RECURSOS_EC2"
original_path: "Project_Documentations/09_Guides/ONDE_SAO_ARMAZENADOS_RECURSOS_EC2.md"
migration_date: "2026-01-31"
---

# Onde Sao Armazenados Recursos Ec2

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/ONDE_SAO_ARMAZENADOS_RECURSOS_EC2.md`*

---

# 📦 Onde São Armazenados os Recursos EC2

## 🎯 Resposta às Perguntas

### ❓ "No verbose essas implementações aparecem?"

**SIM!** ✅ As implementações aparecem nos logs do verbose. Veja exemplos:

```
2025-10-16 21:23:10,410 - INFO -   -> Buscando network insights analyses em us-east-1...
2025-10-16 21:23:10,410 - INFO -   -> 1 network insights analyses em us-east-1 encontrados.

2025-10-16 21:23:12,468 - INFO -   -> Buscando FPGA images em us-east-1...
2025-10-16 21:23:12,468 - INFO -   -> 0 FPGA images em us-east-1 encontrados.

2025-10-16 21:23:13,377 - INFO -   -> Buscando IAM instance profile associations em us-east-1...
2025-10-16 21:23:13,377 - INFO -   -> 0 IAM instance profile associations em us-east-1 encontrados.

2025-10-16 21:23:15,527 - INFO -   -> Buscando instance status em us-east-1...
2025-10-16 21:23:15,527 - INFO -   -> 0 instance status em us-east-1 encontrados.

2025-10-16 21:23:16,039 - INFO -   -> Buscando IPAMs em us-east-1...
2025-10-16 21:23:16,039 - INFO -   -> 0 IPAMs em us-east-1 encontrados.

2025-10-16 21:23:19,213 - INFO -   -> Buscando local gateways em us-east-1...
2025-10-16 21:23:19,213 - INFO -   -> 0 local gateways em us-east-1 encontrados.

2025-10-16 21:23:20,647 - INFO -   -> Buscando locked snapshots em us-east-1...
2025-10-16 21:23:20,647 - INFO -   -> 0 locked snapshots em us-east-1 encontrados.

2025-10-16 21:23:21,057 - INFO -   -> Buscando Mac hosts em us-east-1...
2025-10-16 21:23:21,057 - INFO -   -> 0 Mac hosts em us-east-1 encontrados.

2025-10-16 21:23:21,388 - INFO -   -> Buscando Mac modification tasks em us-east-1...
2025-10-16 21:23:21,388 - INFO -   -> 0 Mac modification tasks em us-east-1 encontrados.
```

**E também no resumo final:**

```
2025-10-16 21:23:21,389 - INFO - Total de network insights analyses: 1
2025-10-16 21:23:21,389 - INFO - Total de export image tasks: 0
2025-10-16 21:23:21,389 - INFO - Total de fast snapshot restores: 0
2025-10-16 21:23:21,389 - INFO - Total de EC2 fleets: 0
2025-10-16 21:23:21,389 - INFO - Total de dedicated hosts: 0
2025-10-16 21:23:21,389 - INFO - Total de IAM instance profile associations: 0
2025-10-16 21:23:21,389 - INFO - Total de image usage reports: 0
2025-10-16 21:23:21,389 - INFO - Total de instance status: 0
2025-10-16 21:23:21,389 - INFO - Total de IPAMs: 0
2025-10-16 21:23:21,389 - INFO - Total de IPv6 pools: 0
2025-10-16 21:23:21,389 - INFO - Total de launch template versions: 0
2025-10-16 21:23:21,389 - INFO - Total de local gateways: 0
2025-10-16 21:23:21,389 - INFO - Total de locked snapshots: 0
2025-10-16 21:23:21,389 - INFO - Total de Mac hosts: 0
```

---

### ❓ "Onde é guardado no banco de dados?"

**No MongoDB, coleção `accounts`** 📊

## 🗄️ Estrutura de Armazenamento no MongoDB

### 📍 Localização

```
Database: guardian_agent
Collection: accounts
Document ID: <account_id> (ex: "846547320482")
```

### 📂 Estrutura do Documento

```json
{
  "_id": "846547320482",
  "account_id": "846547320482",
  "scan_date": "2025-10-16T21:23:41.450Z",
  "services": {
    "ec2": {
      "instances": [...],           // Instâncias EC2
      "volumes": [...],              // Volumes EBS
      "snapshots": [...],            // Snapshots
      "vpcs": [...],                 // VPCs
      "security_groups": [...],      // Security Groups

      // ========== NOVOS RECURSOS DAS 8 ANÁLISES ==========

      // ANÁLISE 1: Network Insights
      "network_insights_access_scope_analyses": [...],
      "network_insights_access_scopes": [...],
      "network_insights_analyses": [...],      // ✅ 1 encontrado
      "network_insights_paths": [...],         // ✅ 1 encontrado

      // ANÁLISE 2: Import/Export
      "conversion_tasks": [...],
      "export_image_tasks": [...],
      "export_tasks": [...],

      // ANÁLISE 3: Fast Launch, Fleets & FPGA
      "fast_launch_images": [...],
      "fast_snapshot_restores": [...],
      "fleets": [...],
      "fpga_images": [...],

      // ANÁLISE 4: Hosts, IAM & Images
      "host_reservation_offerings": [...],     // ✅ 492 encontrados
      "host_reservations": [...],
      "hosts": [...],                          // Dedicated Hosts
      "iam_instance_profile_associations": [...],
      "image_references": [...],
      "image_usage_report_entries": [...],
      "image_usage_reports": [...],

      // ANÁLISE 5: Instances
      "import_image_tasks": [...],
      "import_snapshot_tasks": [...],
      "instance_connect_endpoints": [...],
      "instance_credit_specifications": [...],
      "instance_event_windows": [...],
      "instance_image_metadata": [...],
      "instance_status": [...],
      "instance_topology": [...],

      // ANÁLISE 6: IPAM
      "ipams": [...],
      "ipam_scopes": [...],
      "ipam_pools": [...],
      "ipam_resource_discoveries": [...],
      "ipam_resource_discovery_associations": [...],

      // ANÁLISE 7: Local Gateways, Templates & IPv6
      "ipv6_pools": [...],
      "launch_template_versions": [...],
      "local_gateways": [...],
      "local_gateway_route_tables": [...],
      "local_gateway_route_table_vpc_associations": [...],
      "local_gateway_route_table_virtual_interface_group_associations": [...],
      "local_gateway_virtual_interface_groups": [...],
      "local_gateway_virtual_interfaces": [...],
      "locked_snapshots": [...],
      "mac_hosts": [...],
      "mac_modification_tasks": [...],

      // ANÁLISE 8: Reserved Instances & Route Servers
      "principal_id_format": [...],            // ✅ 1 encontrado
      "public_ipv4_pools": [...],
      "replace_root_volume_tasks": [...],
      "reserved_instances_listings": [...],
      "reserved_instances_modifications": [...],
      "reserved_instances_offerings": [...],   // ⚠️ Limitado a 100
      "route_server_endpoints": [...],
      "route_server_peers": [...],
      "route_servers": [...]
    },
    "s3": {
      "buckets": [...]
    },
    "iam": {
      "users": [...],
      "roles": [...],
      "policies": [...],
      "groups": [...]
    }
  }
}
```

## 🔍 Como Consultar no MongoDB

### Via MongoDB Shell

```javascript
// Conectar ao MongoDB
mongosh

// Selecionar database
use guardian_agent

// Ver estrutura completa
db.accounts.findOne({"account_id": "846547320482"})

// Ver apenas recursos EC2 das novas análises
db.accounts.findOne(
  {"account_id": "846547320482"},
  {
    "services.ec2.network_insights_analyses": 1,
    "services.ec2.fleets": 1,
    "services.ec2.iam_instance_profile_associations": 1,
    "services.ec2.instance_status": 1,
    "services.ec2.ipams": 1,
    "services.ec2.local_gateways": 1,
    "services.ec2.route_servers": 1
  }
)

// Contar recursos de Network Insights
db.accounts.aggregate([
  {$match: {"account_id": "846547320482"}},
  {$project: {
    total_network_insights: {
      $size: "$services.ec2.network_insights_analyses"
    }
  }}
])
```

### Via Python

```python
from pymongo import MongoClient

client = MongoClient("mongodb://localhost:27017/")
db = client.guardian_agent
accounts = db.accounts

# Buscar conta
account = accounts.find_one({"account_id": "846547320482"})

# Acessar recursos EC2
ec2_data = account["services"]["ec2"]

# Ver Network Insights
print(f"Network Insights Analyses: {len(ec2_data['network_insights_analyses'])}")
print(f"Network Insights Paths: {len(ec2_data['network_insights_paths'])}")

# Ver IPAM
print(f"IPAMs: {len(ec2_data['ipams'])}")
print(f"IPAM Scopes: {len(ec2_data['ipam_scopes'])}")

# Ver Local Gateways
print(f"Local Gateways: {len(ec2_data['local_gateways'])}")
print(f"Mac Hosts: {len(ec2_data['mac_hosts'])}")

# Ver Route Servers
print(f"Route Servers: {len(ec2_data['route_servers'])}")
```

## 📊 Código Responsável pelo Armazenamento

O armazenamento é feito no arquivo:
**`src/guardian_agent/orchestrator.py`**

```python
def save_to_mongodb(self, data: dict, account_id: str) -> None:
    """Salva os dados no MongoDB."""

    # Estrutura do documento
    document = {
        "account_id": account_id,
        "scan_date": datetime.now(timezone.utc).isoformat(),
        "services": {
            "ec2": data.get("ec2", {}),    # ← AQUI VÃO OS DADOS EC2
            "s3": data.get("s3", {}),
            "iam": data.get("iam", {})
        }
    }

    # Salva no MongoDB
    self.db.accounts.update_one(
        {"account_id": account_id},
        {"$set": document},
        upsert=True
    )
```

## 🎯 Resumo

| Pergunta | Resposta |
|----------|----------|
| **Aparecem no verbose?** | ✅ SIM - Cada método aparece com `"Buscando X em region..."` |
| **Onde são guardados?** | 📦 MongoDB → Database `guardian_agent` → Collection `accounts` |
| **Estrutura?** | `services.ec2.<nome_do_recurso>[]` |
| **Como acessar?** | Via MongoDB Shell, Python (pymongo), ou Compass |

## ⚠️ Nota Importante

O método `describe_reserved_instances_offerings` foi **limitado a 100 resultados** porque retorna dezenas de milhares de ofertas do marketplace, causando travamento. Se precisar de todas, remova o limite no código (linha 1632 do `ec2_scanner.py`).

---

**Status**: ✅ TODAS as 8 análises implementadas e funcionando!
**Total de métodos EC2**: 122 (78.2% de cobertura)
