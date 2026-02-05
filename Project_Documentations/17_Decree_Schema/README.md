# Decree Schema Repository

> JSON Schemas para Decretos do Guardian Agent

## Estrutura de Pastas

```
17_Decree_Schema/
├── README.md                    # Este arquivo
├── decree_base.schema.json      # Schema base para todos decretos
├── templates/                   # Templates reutilizáveis
│   ├── remediate_template.json
│   ├── terminate_template.json
│   └── flag_only_template.json
├── categories/
│   ├── security/               # Decretos de segurança
│   │   ├── s3_encryption.json
│   │   ├── kms_rotation.json
│   │   ├── open_ssh_kill.json
│   │   └── public_policy_ban.json
│   ├── compliance/             # Decretos de compliance
│   │   ├── iam_mfa_required.json
│   │   └── access_key_rotation.json
│   ├── cost/                   # Decretos de custo
│   │   └── unused_resources.json
│   └── governance/             # Decretos de governança
│       ├── tagging_policy.json
│       └── region_restriction.json
└── decrees/                    # Decretos ativos (produção)
    └── active/
```

## Como Usar

1. Copie um template da pasta `templates/`
2. Customize para seu caso de uso
3. Valide contra `decree_base.schema.json`
4. Salve na categoria apropriada

## Links

- [DECREE_SYSTEM.md](../05_Design/DECREE_SYSTEM.md) - Documentação do sistema
- [AWS_POLICY_CATALOG.md](../05_Design/AWS_POLICY_CATALOG.md) - Catálogo de operações
