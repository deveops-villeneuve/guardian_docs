---
codex: Guardian Agent Enterprise
volume: "Vol_01_Genesis"
volume_title: "Gênese & Estratégia"
chapter_id: "Ch_565c79_USER_PROFILES"
original_path: "Project_Documentations/14_Genesis/Canvas/USER_PROFILES.md"
migration_date: "2026-01-31"
---

# User Profiles

> *From 📕 Gênese & Estratégia | Source: `Project_Documentations/14_Genesis/Canvas/USER_PROFILES.md`*

---

# 👤 User Profiles - Personas

> Perfis detalhados de usuários do Guardian Agent

---

## 1. Demo User - "O Explorador"

### Persona
```
Nome: Alex Developer
Cargo: Dev Junior / Estudante
Empresa: Startup / Universidade
Objetivo: Aprender segurança AWS sem custos
```

### Características
| Aspecto | Detalhe |
|---------|---------|
| **Experiência** | Iniciante em cloud security |
| **Orçamento** | Zero / Limitado |
| **Tempo** | 1-2 horas exploração |
| **Motivação** | Curiosidade, aprendizado |

### Comportamento
- Explora features antes de comprar
- Quer ver valor rápido (< 5 min)
- Sensível a complexidade
- Compartilha descobertas em social

### Pain Points
1. Medo de custos AWS acidentais
2. Falta de dados reais para testar
3. Documentação muito técnica
4. Onboarding longo

### Solução Guardian
- ✅ LocalStack (zero custo AWS)
- ✅ Dados simulados realistas
- ✅ Interface Vault-Tec intuitiva
- ✅ Scan em < 2 minutos

---

## 2. Pro User - "O Profissional"

### Persona
```
Nome: Sarah Security
Cargo: Cloud Security Engineer
Empresa: Empresa média (50-500)
Objetivo: Automatizar security reviews
```

### Características
| Aspecto | Detalhe |
|---------|---------|
| **Experiência** | 3-5 anos em cloud |
| **Orçamento** | $50-200/mês aprovado |
| **Tempo** | Uso semanal |
| **Motivação** | Eficiência, automação |

### Comportamento
- Compara com ferramentas concorrentes
- Valoriza integrações (CLI, API)
- Quer ROI demonstrável
- Usa em múltiplos projetos

### Pain Points
1. Tempo gasto em auditorias manuais
2. Dificuldade em priorizar findings
3. Relatórios genéricos
4. Falta de contexto de custo

### Solução Guardian
- ✅ 412+ scanners automatizados
- ✅ Oracle de predição de custos
- ✅ Priorização inteligente (AI)
- ✅ Reports customizados

---

## 3. Premium User - "O Team Lead"

### Persona
```
Nome: Mike Manager
Cargo: Security Team Lead
Empresa: Empresa média-grande (500-2000)
Objetivo: Gerenciar equipe de security
```

### Características
| Aspecto | Detalhe |
|---------|---------|
| **Experiência** | 7+ anos, gestão de equipe |
| **Orçamento** | $500-1500/mês |
| **Tempo** | Uso diário (delegado) |
| **Motivação** | Visibilidade, controle |

### Comportamento
- Delega execução para equipe
- Revisa dashboards e relatórios
- Apresenta para stakeholders
- Precisa de métricas de compliance

### Pain Points
1. Falta de visibilidade cross-team
2. Relatórios não-executivos
3. Dificuldade em demonstrar progresso
4. Colaboração fragmentada

### Solução Guardian
- ✅ Dashboard multi-user
- ✅ Executive reports (PDF)
- ✅ Métricas de compliance trend
- ✅ Compartilhamento de scans

---

## 4. Enterprise User - "O CISO"

### Persona
```
Nome: Christine Chief
Cargo: CISO / VP Security
Empresa: Enterprise (2000+)
Objetivo: Compliance organizacional
```

### Características
| Aspecto | Detalhe |
|---------|---------|
| **Experiência** | 15+ anos, C-level |
| **Orçamento** | $5000+/mês |
| **Tempo** | Reviews mensais |
| **Motivação** | Risk reduction, compliance |

### Comportamento
- Foca em estratégia, não operação
- Precisa de audit trails
- Exige SLA e suporte
- Multi-cloud, multi-account

### Pain Points
1. Visibilidade em 100+ contas AWS
2. Compliance com CIS, SOC2, PCI
3. Tempo de resposta a incidentes
4. Audit requirements

### Solução Guardian
- ✅ AWS Organizations integration
- ✅ Auto-remediation playbooks
- ✅ Full audit logging (Postgres)
- ✅ mTLS authentication

---

## 5. Administrator - "O DevOps Master"

### Persona
```
Nome: Dave DevOps
Cargo: Platform Engineer / SRE
Empresa: Guardian Agent (interno)
Objetivo: Gerenciar a plataforma
```

### Características
| Aspecto | Detalhe |
|---------|---------|
| **Experiência** | Expert em infraestrutura |
| **Acesso** | Full system access |
| **Foco** | Uptime, performance |
| **Responsabilidade** | Todos os tenants |

### Comportamento
- Monitora health do sistema
- Gerencia feature flags
- Responde a incidentes
- Onboarda enterprise clients

### Ferramentas
- `guardian-cli admin decree`
- `guardian-cli admin revoke-all`
- `guardian-cli admin supreme`
- Feature flag console

### Poderes
| Poder | Descrição |
|-------|-----------|
| `create-user` | Criar usuários |
| `set-tier` | Alterar tier |
| `revoke-all` | Revogar sessões |
| `decree` | Políticas globais |
| `audit-savings` | Ver economias |

---

## 📊 Comparativo de Acesso

```mermaid
graph TB
    subgraph "Pirâmide de Acesso"
        A[Administrator] --> B[Enterprise]
        B --> C[Premium]
        C --> D[Pro]
        D --> E[Demo]
    end

    style A fill:#ff6b6b
    style B fill:#feca57
    style C fill:#48dbfb
    style D fill:#1dd1a1
    style E fill:#c8d6e5
```

---

## 🎯 Feature Access por Tier

| Feature | Demo | Pro | Premium | Enterprise | Admin |
|---------|:----:|:---:|:-------:|:----------:|:-----:|
| Sandbox Scan | ✅ | ✅ | ✅ | ✅ | ✅ |
| Real AWS Scan | ❌ | ✅ | ✅ | ✅ | ✅ |
| Oracle Insights | ❌ | ✅ | ✅ | ✅ | ✅ |
| Export Reports | ❌ | ✅ | ✅ | ✅ | ✅ |
| Multi-user | ❌ | ❌ | ✅ | ✅ | ✅ |
| Scheduled Scans | ❌ | ❌ | ✅ | ✅ | ✅ |
| Multi-account | ❌ | ❌ | ❌ | ✅ | ✅ |
| Auto-remediation | ❌ | ❌ | ❌ | ✅ | ✅ |
| mTLS Auth | ❌ | ❌ | ❌ | ✅ | ✅ |
| Audit Logs | ❌ | ❌ | ❌ | ✅ | ✅ |
| User Management | ❌ | ❌ | ❌ | ❌ | ✅ |
| Feature Flags | ❌ | ❌ | ❌ | ❌ | ✅ |
| System Decrees | ❌ | ❌ | ❌ | ❌ | ✅ |
