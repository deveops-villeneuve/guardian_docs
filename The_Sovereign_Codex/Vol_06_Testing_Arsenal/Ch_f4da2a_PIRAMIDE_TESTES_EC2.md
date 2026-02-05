---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_f4da2a_PIRAMIDE_TESTES_EC2"
original_path: "Project_Documentations/03_Testing/Strategy/PIRAMIDE_TESTES_EC2.md"
migration_date: "2026-01-31"
---

# Piramide Testes Ec2

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Strategy/PIRAMIDE_TESTES_EC2.md`*

---

# 🔺 PIRÂMIDE DE TESTES EC2 - BLOCOS DE CONSTRUÇÃO

**Data**: 16 de Outubro de 2025
**Status**: Planejamento
**Meta**: 43 testes (40 unit + 3 integration)
**Padrão**: Seguir estrutura IAM (88% coverage)

---

## 🔺 VISUALIZAÇÃO DA PIRÂMIDE

```
                      ╔════════════════════╗
                      ║   E2E (FUTURO)     ║  Nível 3 (Opcional)
                      ║   0 testes         ║
                      ╚════════════════════╝
                   ╔════════════════════════════╗
                   ║   INTEGRATION TESTS        ║  Nível 2
                   ║   3 testes (6h cada)       ║  BLOCO 13
                   ╚════════════════════════════╝
          ╔════════════════════════════════════════════╗
          ║         UNIT TESTS                         ║  Nível 1
          ║   40 testes (11 blocos × 3-5 testes)      ║  BLOCOS 1-11
          ╚════════════════════════════════════════════╝
```

---

## 📦 BLOCOS DE CONSTRUÇÃO (13 BLOCOS)

### NÍVEL 1: TESTES UNITÁRIOS (40 testes, 11 blocos)

---

#### 🟦 BLOCO 1: Core Compute (4 testes) ⭐⭐⭐⭐⭐
**Prioridade**: CRÍTICA
**Tempo Estimado**: 45-60 minutos
**Arquivo**: `test_ec2_scanner_core_compute.py`

**Testes**:
1. `test_describe_instances_paginator`
   - Mock: Reservations com 2 páginas
   - Validar: 5 instâncias totais
   - Validar: Campo 'Region' adicionado
   - Validar: Estrutura Instances dentro de Reservations

2. `test_describe_volumes_paginator`
   - Mock: 2 páginas de volumes
   - Validar: 10 volumes totais
   - Validar: Campos Size, State, VolumeType
   - Validar: Campo 'Region' adicionado

3. `test_describe_snapshots_paginator`
   - Mock: 2 páginas de snapshots (OwnerIds=['self'])
   - Validar: 8 snapshots totais
   - Validar: Filtro OwnerIds aplicado
   - Validar: Campos VolumeSize, Progress

4. `test_describe_images_paginator`
   - Mock: 2 páginas de AMIs (Owners=['self'])
   - Validar: 6 images totais
   - Validar: Filtro Owners aplicado
   - Validar: Campos ImageId, Name, State

**Dependências**: moto (EC2 mock)

---

#### 🟦 BLOCO 2: Networking Core (5 testes) ⭐⭐⭐⭐⭐
**Prioridade**: CRÍTICA
**Tempo Estimado**: 60-75 minutos
**Arquivo**: `test_ec2_scanner_networking_core.py`

**Testes**:
1. `test_describe_vpcs_paginator`
   - Mock: 2 VPCs
   - Validar: CidrBlock, State, IsDefault

2. `test_describe_subnets_paginator`
   - Mock: 4 subnets (2 por VPC)
   - Validar: VpcId, CidrBlock, AvailabilityZone

3. `test_describe_security_groups_paginator`
   - Mock: 3 security groups
   - Validar: GroupId, GroupName, IpPermissions

4. `test_describe_network_interfaces_paginator`
   - Mock: 5 ENIs
   - Validar: NetworkInterfaceId, SubnetId, Attachment

5. `test_describe_route_tables_paginator`
   - Mock: 3 route tables
   - Validar: Routes, Associations

**Dependências**: moto (EC2 mock), VPC setup

---

#### 🟦 BLOCO 3: Connectivity (4 testes) ⭐⭐⭐⭐
**Prioridade**: ALTA
**Tempo Estimado**: 45-60 minutos
**Arquivo**: `test_ec2_scanner_connectivity.py`

**Testes**:
1. `test_describe_internet_gateways_paginator`
   - Mock: 2 IGWs
   - Validar: Attachments (VPCs)

2. `test_describe_nat_gateways_paginator`
   - Mock: 2 NAT Gateways
   - Validar: State, SubnetId, NatGatewayAddresses

3. `test_describe_addresses_paginator`
   - Mock: 5 Elastic IPs
   - Validar: PublicIp, AllocationId, AssociationId

4. `test_describe_vpc_peering_connections_paginator`
   - Mock: 2 peering connections
   - Validar: AccepterVpcInfo, RequesterVpcInfo, Status

**Dependências**: moto (EC2 mock), VPC setup

---

#### 🟦 BLOCO 4: Security & Access (4 testes) ⭐⭐⭐⭐
**Prioridade**: ALTA
**Tempo Estimado**: 45-60 minutos
**Arquivo**: `test_ec2_scanner_security.py`

**Testes**:
1. `test_describe_key_pairs_paginator`
   - Mock: 3 key pairs
   - Validar: KeyName, KeyFingerprint, KeyType

2. `test_describe_network_acls_paginator`
   - Mock: 2 Network ACLs
   - Validar: Entries (rules), Associations

3. `test_describe_placement_groups_paginator`
   - Mock: 2 placement groups
   - Validar: GroupName, Strategy (cluster/spread)

4. `test_describe_tags_paginator`
   - Mock: 10 tags de diferentes recursos
   - Validar: ResourceId, Key, Value, ResourceType

**Dependências**: moto (EC2 mock)

---

#### 🟦 BLOCO 5: Advanced Networking (3 testes) ⭐⭐⭐
**Prioridade**: MÉDIA
**Tempo Estimado**: 30-45 minutos
**Arquivo**: `test_ec2_scanner_advanced_networking.py`

**Testes**:
1. `test_describe_transit_gateways_paginator`
   - Mock: 2 Transit Gateways
   - Validar: State, Options, Tags

2. `test_describe_vpn_connections_paginator`
   - Mock: 2 VPN Connections
   - Validar: VgwTelemetry, State, CustomerGatewayId

3. `test_describe_vpn_gateways_paginator`
   - Mock: 2 VPN Gateways
   - Validar: VpcAttachments, State, Type

**Dependências**: moto (EC2 mock - verificar suporte TGW/VPN)

---

#### 🟦 BLOCO 6: Compute Avançado (3 testes) ⭐⭐⭐
**Prioridade**: MÉDIA
**Tempo Estimado**: 30-45 minutos
**Arquivo**: `test_ec2_scanner_compute_advanced.py`

**Testes**:
1. `test_describe_reserved_instances_paginator`
   - Mock: 3 Reserved Instances
   - Validar: InstanceType, State, Start/End dates

2. `test_describe_spot_instance_requests_paginator`
   - Mock: 4 Spot Requests
   - Validar: SpotPrice, State, InstanceId

3. `test_describe_launch_templates_paginator`
   - Mock: 3 Launch Templates
   - Validar: LaunchTemplateName, LatestVersionNumber

**Dependências**: moto (EC2 mock)

---

#### 🟦 BLOCO 7: Networking Avançado (4 testes) ⭐⭐⭐
**Prioridade**: MÉDIA
**Tempo Estimado**: 45-60 minutos
**Arquivo**: `test_ec2_scanner_networking_advanced.py`

**Testes**:
1. `test_describe_vpc_endpoints_paginator`
   - Mock: 3 VPC Endpoints (Interface, Gateway)
   - Validar: ServiceName, State, VpcEndpointType

2. `test_describe_flow_logs_paginator`
   - Mock: 2 Flow Logs
   - Validar: ResourceId, FlowLogStatus, LogDestination

3. `test_describe_customer_gateways_paginator`
   - Mock: 2 Customer Gateways
   - Validar: IpAddress, State, Type

4. `test_describe_dhcp_options_paginator`
   - Mock: 2 DHCP Options
   - Validar: DhcpConfigurations (domain-name, etc)

**Dependências**: moto (EC2 mock - verificar suporte)

---

#### 🟦 BLOCO 8: Storage & Management (3 testes) ⭐⭐
**Prioridade**: BAIXA
**Tempo Estimado**: 30-45 minutos
**Arquivo**: `test_ec2_scanner_storage_mgmt.py`

**Testes**:
1. `test_describe_egress_only_internet_gateways_paginator`
   - Mock: 2 Egress-only IGWs (IPv6)
   - Validar: Attachments (VPCs)

2. `test_describe_managed_prefix_lists_paginator`
   - Mock: 3 Managed Prefix Lists
   - Validar: PrefixListName, AddressFamily, Entries

3. `test_describe_elastic_gpus_paginator`
   - Mock: 2 Elastic GPUs
   - Validar: ElasticGpuId, InstanceId, State

**Dependências**: moto (EC2 mock - verificar suporte)

---

#### 🟦 BLOCO 9: Metadata & Discovery (4 testes) ⭐⭐⭐⭐
**Prioridade**: ALTA (dados reais críticos)
**Tempo Estimado**: 45-60 minutos
**Arquivo**: `test_ec2_scanner_metadata.py`

**Testes**:
1. `test_describe_availability_zones_paginator`
   - Mock: 6 AZs (us-east-1a até us-east-1f)
   - Validar: ZoneName, State, RegionName

2. `test_describe_regions_paginator`
   - Mock: 5 Regions (us-east-1, us-west-2, etc)
   - Validar: RegionName, Endpoint

3. `test_describe_instance_types_paginator`
   - Mock: 20 instance types (t2.micro, m5.large, etc)
   - Validar: InstanceType, VCpuInfo, MemoryInfo

4. `test_describe_instance_type_offerings_paginator`
   - Mock: 30 offerings (tipos × AZs)
   - Validar: InstanceType, LocationType, Location

**Dependências**: moto (EC2 mock)

---

#### 🟦 BLOCO 10: Networking Detalhado (3 testes) ⭐⭐⭐
**Prioridade**: MÉDIA
**Tempo Estimado**: 30-45 minutos
**Arquivo**: `test_ec2_scanner_networking_detailed.py`

**Testes**:
1. `test_describe_network_interface_permissions_paginator`
   - Mock: 3 ENI Permissions
   - Validar: NetworkInterfacePermissionId, PermissionState

2. `test_describe_prefix_lists_paginator`
   - Mock: 5 Prefix Lists (AWS managed: S3, DynamoDB, etc)
   - Validar: PrefixListName, Cidrs

3. `test_describe_security_group_rules_paginator`
   - Mock: 15 SG rules individuais
   - Validar: GroupId, IpProtocol, FromPort, ToPort, CidrIpv4

**Dependências**: moto (EC2 mock)

---

#### 🟦 BLOCO 11: VPC Advanced (3 testes) ⭐⭐⭐
**Prioridade**: MÉDIA
**Tempo Estimado**: 30-45 minutos
**Arquivo**: `test_ec2_scanner_vpc_advanced.py`

**Testes**:
1. `test_describe_vpc_endpoint_services_paginator`
   - Mock: 10 VPC Endpoint Services (s3, ec2, dynamodb, etc)
   - Validar: ServiceName, ServiceType, Owner

2. `test_describe_vpc_endpoint_connections_paginator`
   - Mock: 3 VPC Endpoint Connections
   - Validar: VpcEndpointId, ServiceId, VpcEndpointState

3. `test_describe_transit_gateway_attachments_paginator`
   - Mock: 4 TGW Attachments
   - Validar: TransitGatewayAttachmentId, ResourceType, State

**Dependências**: moto (EC2 mock - verificar suporte)

---

### NÍVEL 2: TESTES DE INTEGRAÇÃO (3 testes, 1 bloco)

---

#### 🟨 BLOCO 12: Integration Tests (3 testes) ⭐⭐⭐⭐⭐
**Prioridade**: CRÍTICA
**Tempo Estimado**: 60-90 minutos
**Arquivo**: `test_ec2_scanner_integration.py`

**Testes**:
1. `test_ec2_scanner_full_scan_multi_region`
   - Setup: Mock multi-região (us-east-1, us-west-2)
   - Executar: scan() com 2 regiões
   - Validar: Recursos de ambas regiões
   - Validar: Campo 'Region' correto em cada recurso
   - Validar: Paralelização funcionando
   - Validar: Merge de dados correto

2. `test_ec2_scanner_all_40_paginators_together`
   - Setup: Mock TODOS os 40 paginators com dados
   - Executar: scan() completo
   - Validar: 40 tipos de recursos capturados
   - Validar: Estrutura ec2_data completa
   - Validar: Nenhum recurso perdido
   - Validar: Logging adequado

3. `test_ec2_scanner_error_handling`
   - Setup: Mock com erros (ClientError, throttling, etc)
   - Executar: scan() com erros
   - Validar: Graceful degradation
   - Validar: Logging de erros
   - Validar: Outros paginators continuam funcionando
   - Validar: Retorna listas vazias para recursos com erro

**Dependências**: moto (EC2 mock completo), pytest fixtures

---

### NÍVEL 3: TESTES E2E (FUTURO - OPCIONAL)

---

#### 🟩 BLOCO 13: E2E Tests (2 testes) ⭐⭐
**Prioridade**: BAIXA (Opcional)
**Tempo Estimado**: 60-90 minutos
**Arquivo**: `test_ec2_scanner_e2e.py`

**Testes**:
1. `test_ec2_scanner_e2e_with_mongodb`
   - Setup: MongoDB real (testcontainers)
   - Executar: Fluxo completo (Orchestrator → Scanner → MongoDB)
   - Validar: Dados salvos corretamente
   - Validar: Schemas aplicados
   - Validar: Timestamps corretos

2. `test_ec2_scanner_e2e_with_real_aws` (⚠️ cuidado com custos)
   - Setup: AWS real (conta de testes)
   - Executar: Scan real (região limitada)
   - Validar: Recursos reais capturados
   - Validar: Performance aceitável
   - Validar: Sem erros

**Dependências**: testcontainers (MongoDB), AWS real (opcional)

---

## 📊 RESUMO DOS BLOCOS

### Distribuição por Prioridade

| Prioridade | Blocos | Testes | Tempo Estimado |
|------------|--------|--------|----------------|
| CRÍTICA ⭐⭐⭐⭐⭐ | 3 | 12 | 2h 45min - 3h 45min |
| ALTA ⭐⭐⭐⭐ | 3 | 12 | 2h 15min - 3h |
| MÉDIA ⭐⭐⭐ | 5 | 16 | 2h 30min - 3h 45min |
| BAIXA ⭐⭐ | 1 | 3 | 30min - 45min |

**TOTAL UNIT TESTS**: 11 blocos, 40 testes, ~4h 30min - 6h 15min

**INTEGRATION TESTS**: 1 bloco, 3 testes, ~1h - 1h 30min

**E2E TESTS** (Opcional): 1 bloco, 2 testes, ~1h - 1h 30min

**TOTAL GERAL**: 13 blocos, 45 testes, ~6h 30min - 9h 15min

---

## 🎯 ORDEM DE IMPLEMENTAÇÃO RECOMENDADA

### Sprint 1: Fundação (Críticos)
1. ✅ BLOCO 1: Core Compute (4 testes) - 1h
2. ✅ BLOCO 2: Networking Core (5 testes) - 1h 15min
3. ✅ BLOCO 12: Integration (3 testes) - 1h 30min

**Total Sprint 1**: 3 blocos, 12 testes, ~3h 45min

### Sprint 2: Expansão (Altos)
4. ✅ BLOCO 3: Connectivity (4 testes) - 1h
5. ✅ BLOCO 4: Security (4 testes) - 1h
6. ✅ BLOCO 9: Metadata (4 testes) - 1h

**Total Sprint 2**: 3 blocos, 12 testes, ~3h

### Sprint 3: Completude (Médios)
7. ✅ BLOCO 5: Advanced Networking (3 testes) - 45min
8. ✅ BLOCO 6: Compute Avançado (3 testes) - 45min
9. ✅ BLOCO 7: Networking Avançado (4 testes) - 1h
10. ✅ BLOCO 10: Networking Detalhado (3 testes) - 45min
11. ✅ BLOCO 11: VPC Advanced (3 testes) - 45min

**Total Sprint 3**: 5 blocos, 16 testes, ~4h

### Sprint 4: Polimento (Baixos + Opcional)
12. ✅ BLOCO 8: Storage & Management (3 testes) - 45min
13. ⏭️ BLOCO 13: E2E (2 testes) - 1h 30min (Opcional)

**Total Sprint 4**: 2 blocos, 5 testes, ~2h 15min

---

## 📋 CHECKLIST GLOBAL

### Blocos Unitários (11)
- [ ] BLOCO 1: Core Compute (4 testes) ⭐⭐⭐⭐⭐
- [ ] BLOCO 2: Networking Core (5 testes) ⭐⭐⭐⭐⭐
- [ ] BLOCO 3: Connectivity (4 testes) ⭐⭐⭐⭐
- [ ] BLOCO 4: Security (4 testes) ⭐⭐⭐⭐
- [ ] BLOCO 5: Advanced Networking (3 testes) ⭐⭐⭐
- [ ] BLOCO 6: Compute Avançado (3 testes) ⭐⭐⭐
- [ ] BLOCO 7: Networking Avançado (4 testes) ⭐⭐⭐
- [ ] BLOCO 8: Storage & Management (3 testes) ⭐⭐
- [ ] BLOCO 9: Metadata (4 testes) ⭐⭐⭐⭐
- [ ] BLOCO 10: Networking Detalhado (3 testes) ⭐⭐⭐
- [ ] BLOCO 11: VPC Advanced (3 testes) ⭐⭐⭐

### Blocos de Integração (1)
- [ ] BLOCO 12: Integration Tests (3 testes) ⭐⭐⭐⭐⭐

### Blocos E2E (1 - Opcional)
- [ ] BLOCO 13: E2E Tests (2 testes) ⭐⭐

---

## 🚀 COMEÇAR AGORA

**Próxima Ação**: Implementar BLOCO 1 (Core Compute, 4 testes, 1h)

**Comando**:
```bash
# Criar arquivo de teste
touch tests/plugins/compute/ec2/unit/test_ec2_scanner_core_compute.py

# Começar implementação
# Sprint 1 → Bloco 1 → 4 testes críticos
```

---

*Documento: docs/PIRAMIDE_TESTES_EC2.md*
*Total: 13 blocos, 45 testes, 6h 30min - 9h 15min*
*Próximo: Sprint 1 - Bloco 1 (Core Compute)*
