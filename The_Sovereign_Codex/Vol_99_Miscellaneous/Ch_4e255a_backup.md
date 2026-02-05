---
codex: Guardian Agent Enterprise
volume: "Vol_99_Miscellaneous"
volume_title: "Miscellaneous"
chapter_id: "Ch_4e255a_backup"
original_path: ".agent/workflows/backup.md"
migration_date: "2026-01-31"
---

# Backup

> *From 📁 Miscellaneous | Source: `.agent/workflows/backup.md`*

---

# 🔄 Backup Workflow

Este workflow documenta procedimentos de backup e recuperação para proteger contra mudanças problemáticas.

## Antes de Qualquer Mudança Significativa

// turbo

### 1. Criar Backup Tag

```bash
git tag -a "backup-$(date +%Y%m%d-%H%M%S)" -m "Backup antes de: [DESCRIÇÃO]"
```

// turbo

### 2. Verificar Tag Criada

```bash
git tag -l "backup-*" | tail -5
```

### 3. Push Tag para Remote (Opcional)

```bash
git push origin --tags
```

---

## Para Recuperar de Problemas

### Opção A: Reverter para o Backup

```bash
# Ver tags disponíveis
git tag -l "backup-*"

# Reverter para o backup
git checkout backup-YYYYMMDD-HHMMSS

# Criar branch a partir do backup
git checkout -b recovery-from-backup
```

### Opção B: Reverter Último Commit

```bash
# Desfazer último commit mantendo alterações
git reset --soft HEAD~1

# Desfazer último commit descartando alterações
git reset --hard HEAD~1
```

### Opção C: Reverter Commit Específico

```bash
# Ver histórico
git log --oneline -20

# Reverter para commit específico
git revert <commit-hash>
```

---

## Tags de Backup Existentes

Para listar todos os backups:

```bash
git tag -l "backup-*" --sort=-creatordate
```

---

## Boas Práticas

1. **Sempre criar backup** antes de implementações grandes
2. **Nomear backups** com descrição clara
3. **Manter 5-10 backups** mais recentes
4. **Push tags** para remote como segurança extra

---

*Workflow atualizado: 2026-01-02*
