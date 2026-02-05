# 📐 Modelo Matemático: AWS como Teoria de Conjuntos

## Hierarquia AWS = Teoria de Conjuntos (Cantor)

| Cantor | AWS | Símbolo |
|--------|-----|---------|
| Conjunto Universal | Account | U |
| Subconjunto | VPC | A ⊂ U |
| Subconjunto do subconjunto | Subnet | B ⊂ A |
| Elemento | EC2, Lambda, S3 | x ∈ B |

## Operações de Pertencimento

```
Account (U)
   └── VPC ⊆ U
         └── Subnet ⊆ VPC
               └── Resource ∈ Subnet
```

## Exemplo Real

```
AWS Account: 846547320482
   ├── vpc-phillips ∈ Account
   │     └── (sem subnets)
   │
   └── vpc-0e9748e9428a29679 ∈ Account
         ├── subnet-0c5c09a1b5a6efd4e ⊂ VPC
         │     └── VM_Phillips ∈ Subnet
         ├── subnet-0b3f979b6e3ca2d6c ⊂ VPC
         ├── subnet-0836ec7867f7576cc ⊂ VPC
         └── ... (mais subnets)
```

## No Código (VPCTableSidebar)

```typescript
// Verificar pertencimento: r ∈ VPC
const vpcResources = resources.filter(r =>
    r.parentId === vpc.id ||           // Pertence diretamente
    r.vpc_id === vpcId ||              // Campo explícito
    vpcSubnets.some(s => r ∈ s)        // Pertence via subnet
)
```

## Referência

- **Georg Cantor** (1845-1918) - Teoria Geral dos Conjuntos
- **∈** = pertence a (elemento)
- **⊂** = está contido em (subconjunto próprio)
- **⊆** = subconjunto
