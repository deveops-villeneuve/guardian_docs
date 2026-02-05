---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_2b7b61_README"
original_path: "Project_Documentations/14_Genesis/Canvas/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/README.md`*

---

# 🎨 Genesis Canvas - UX/UI Journey Maps

> Jornadas de Usuário e Perfis do Guardian Agent Enterprise

**Data**: 2025-12-27
**Fase**: AWS (Primeira Fase)

---

## 📊 Visão Geral dos Perfis

| Perfil | Preço | Uso | Foco |
|--------|-------|-----|------|
| **Demo** | Grátis | Aprendizado | Sandbox LocalStack |
| **Pro** | $49/mês | Profissionais | AWS Real + Oracle |
| **Premium** | $149/mês | Equipes | Multi-user + Reports |
| **Enterprise** | Custom | Organizações | Multi-account + mTLS |
| **Administrator** | - | Sistema | Gestão completa |

---

## 📁 Estrutura

```
Genesis_Canvas/
├── README.md                    # Este índice
├── USER_PROFILES.md             # Personas detalhadas
├── journeys/
│   ├── DEMO_JOURNEY.md          # Jornada Demo Tier
│   ├── PRO_JOURNEY.md           # Jornada Pro
│   ├── PREMIUM_JOURNEY.md       # Jornada Premium
│   ├── ENTERPRISE_JOURNEY.md    # Jornada Enterprise
│   └── ADMIN_JOURNEY.md         # Jornada Administrator
└── AWS_SERVICES_MATRIX.md       # Matriz de serviços AWS
```

---

## 🎯 Jornada Resumida por Perfil

### Demo Tier 🆓
```
[Signup] → [Device Flow Auth] → [Sandbox Scan] → [View Findings] → [Upgrade CTA]
                                      ↓
                              [LocalStack Mock]
```

### Pro Tier 💼
```
[Login] → [Connect AWS] → [Full Scan] → [Oracle Insights] → [Export Report]
                               ↓
                        [Real AWS API]
```

### Premium Tier 👥
```
[Admin Setup] → [Invite Team] → [Scheduled Scans] → [Dashboard] → [Compliance Reports]
                                       ↓
                              [Multi-user + Sharing]
```

### Enterprise Tier 🏢
```
[mTLS Setup] → [Connect Org] → [Multi-Account] → [Auto-Remediation] → [Audit Logs]
                                     ↓
                           [AWS Organizations]
```

### Administrator 🔑
```
[Supreme Auth] → [User Management] → [Feature Flags] → [System Health] → [Decree]
                        ↓
                 [Full System Access]
```

---

## 🔗 Links Rápidos

- [Perfis de Usuário](USER_PROFILES.md)
- [Matriz de Serviços AWS](AWS_SERVICES_MATRIX.md)
- [Jornada Demo](journeys/DEMO_JOURNEY.md)
- [Jornada Pro](journeys/PRO_JOURNEY.md)
- [Jornada Premium](journeys/PREMIUM_JOURNEY.md)
- [Jornada Enterprise](journeys/ENTERPRISE_JOURNEY.md)
- [Jornada Administrator](journeys/ADMIN_JOURNEY.md)

---

*Guardian Agent Enterprise - Phase 1: AWS*
