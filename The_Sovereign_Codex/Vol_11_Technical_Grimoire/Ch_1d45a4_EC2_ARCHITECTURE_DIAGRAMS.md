---
codex: Guardian Agent Enterprise
volume: "Vol_11_Technical_Grimoire"
volume_title: "Grimório Técnico"
chapter_id: "Ch_1d45a4_EC2_ARCHITECTURE_DIAGRAMS"
original_path: "Project_Documentations/04_Architecture/03_technology/EC2_ARCHITECTURE_DIAGRAMS.md"
migration_date: "2026-01-31"
---

# Ec2 Architecture Diagrams

> *From 📖 Grimório Técnico | Source: `Project_Documentations/04_Architecture/03_technology/EC2_ARCHITECTURE_DIAGRAMS.md`*

---

# Arquitetura EC2Scanner - Diagrama Mermaid

## Estrutura do Padrão Composite

```mermaid
classDiagram
    class CompositeScanner {
        <<abstract>>
        +List~BaseScannerWithErrorHandling~ sub_scanners
        +register_scanner(scanner_cls)
        +scan(regions) Dict
        +get_service_name() str
    }

    class EC2Scanner {
        +get_service_name() str
        +_register_sub_scanners()
    }

    class BaseEC2SubScanner {
        <<abstract>>
        +scan_region(region) Dict
        +_paginate_and_collect()
        +_paginate_and_collect_optimized()
    }

    class EC2InstanceScanner {
        +scan_region(region) Dict
    }

    class EC2VolumeScanner {
        +scan_region(region) Dict
    }

    class EC2NetworkScanner {
        +scan_region(region) Dict
    }

    class EC2SnapshotScanner {
        +scan_region(region) Dict
    }

    class EC2GlobalConfigScanner {
        +scan_region(region) Dict
    }

    CompositeScanner <|-- EC2Scanner
    BaseEC2SubScanner <|-- EC2InstanceScanner
    BaseEC2SubScanner <|-- EC2VolumeScanner
    BaseEC2SubScanner <|-- EC2NetworkScanner
    BaseEC2SubScanner <|-- EC2SnapshotScanner
    BaseEC2SubScanner <|-- EC2GlobalConfigScanner
    EC2Scanner o-- EC2InstanceScanner : contains
    EC2Scanner o-- EC2VolumeScanner : contains
    EC2Scanner o-- EC2NetworkScanner : contains
    EC2Scanner o-- EC2SnapshotScanner : contains
    EC2Scanner o-- EC2GlobalConfigScanner : contains
```

## Fluxo de Execução

```mermaid
sequenceDiagram
    participant Client
    participant EC2Scanner
    participant InstanceScanner
    participant VolumeScanner
    participant NetworkScanner

    Client->>EC2Scanner: scan(["us-east-1"])
    EC2Scanner->>InstanceScanner: scan(["us-east-1"])
    InstanceScanner-->>EC2Scanner: {"instances": [...]}
    EC2Scanner->>VolumeScanner: scan(["us-east-1"])
    VolumeScanner-->>EC2Scanner: {"volumes": [...]}
    EC2Scanner->>NetworkScanner: scan(["us-east-1"])
    NetworkScanner-->>EC2Scanner: {"vpcs": [...], "subnets": [...]}
    EC2Scanner-->>Client: Aggregated Results
```

## Hierarquia de Sub-Scanners

```mermaid
graph TD
    A[EC2Scanner] --> B[Core Resources]
    A --> C[Networking]
    A --> D[Security]
    A --> E[Advanced Features]
    A --> F[Management]

    B --> B1[EC2InstanceScanner]
    B --> B2[EC2VolumeScanner]
    B --> B3[EC2SnapshotScanner]
    B --> B4[EC2ImageScanner]

    C --> C1[EC2NetworkScanner]
    C --> C2[EC2AdvancedNetworkScanner]
    C --> C3[EC2VpcAdvancedScanner]
    C --> C4[EC2NetworkDetailedScanner]
    C --> C5[EC2NetworkInsightsScanner]
    C --> C6[EC2NetworkSecurityScanner]

    D --> D1[EC2SecurityScanner]
    D --> D2[EC2VerifiedAccessScanner]

    E --> E1[EC2AdvancedComputeScanner]
    E --> E2[EC2CapacityScanner]
    E --> E3[EC2HostsScanner]
    E --> E4[EC2MacScanner]
    E --> E5[EC2IpamScanner]

    F --> F1[EC2StorageManagementScanner]
    F --> F2[EC2MetadataScanner]
    F --> F3[EC2ImportExportScanner]
    F --> F4[EC2TagScanner]
    F --> F5[EC2GlobalConfigScanner]
```

## Distribuição de Responsabilidades

```mermaid
pie title "Distribuição de Recursos por Categoria"
    "Core Resources (Instances, Volumes, Snapshots, Images)" : 30
    "Networking (VPC, Subnets, Security Groups, etc.)" : 35
    "Security (Keys, ACLs, Verified Access)" : 10
    "Advanced Features (Compute, Capacity, IPAM)" : 15
    "Management (Tags, Metadata, Import/Export)" : 10
```

## Padrão de Agregação de Dados

```mermaid
flowchart LR
    A[EC2Scanner.scan] --> B{For each sub-scanner}
    B --> C[Call scanner.scan]
    C --> D[Merge results]
    D --> E{More scanners?}
    E -->|Yes| B
    E -->|No| F[Return aggregated_results]
```
