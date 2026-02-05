---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_f4609b_README_TESTES_AWS_REAL"
original_path: "Project_Documentations/03_Testing/Legacy_Runners/README_TESTES_AWS_REAL.md"
migration_date: "2026-01-31"
---

# Readme Testes Aws Real

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Legacy_Runners/README_TESTES_AWS_REAL.md`*

---

# 🧪 GUIA: Testes com AWS Real

**Objetivo**: Executar Guardian Agent contra conta AWS real
**Pré-requisito**: Conta AWS de testes (não produção)
**Tempo**: ~15-30 minutos

---

## 📋 PASSO A PASSO

### 1. Preparar Credenciais AWS

#### Opção A: IAM User (Recomendado para testes)

1. Acesse AWS Console → IAM → Users
2. Crie novo user: `guardian-agent-test`
3. Anexe policy `ReadOnlyAccess` ou crie custom:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "iam:Get*",
        "iam:List*",
        "iam:Simulate*",
        "sts:GetCallerIdentity"
      ],
      "Resource": "*"
    }
  ]
}
```

4. Gere Access Key
5. Salve: Access Key ID e Secret Access Key

#### Opção B: Temporary Credentials (Mais Seguro)

```bash
# Usando AWS CLI com MFA
aws sts get-session-token --serial-number arn:aws:iam::ACCOUNT:mfa/USER --token-code 123456

# Copie: AccessKeyId, SecretAccessKey, SessionToken
```

---

### 2. Configurar Arquivo .env

```bash
# Copiar template
cp ENV_TEMPLATE.txt .env

# Editar com suas credenciais
nano .env  # ou vim, code, etc.
```

**Conteúdo do .env**:
```bash
AWS_ACCESS_KEY_ID=AKIA...
AWS_SECRET_ACCESS_KEY=...
SERVICES_TO_SCAN=iam
REGIONS_TO_SCAN=us-east-1
MONGO_URI=mongodb://localhost:27017/
DB_NAME=guardian_agent_test
```

---

### 3. Iniciar MongoDB

#### Opção A: Docker (Recomendado)

```bash
docker run -d \
  --name guardian-mongo \
  -p 27017:27017 \
  mongo:latest

# Verificar
docker ps | grep guardian-mongo
```

#### Opção B: Local

```bash
# Ubuntu/Debian
sudo systemctl start mongod

# macOS
brew services start mongodb-community
```

**Validar MongoDB**:
```bash
mongosh --eval "db.version()"
```

---

### 4. Validar Ambiente

```bash
# Executar script de validação
poetry run python validate_environment.py
```

**Saída esperada**:
```
✅ PASS - AWS Credentials
✅ PASS - IAM Permissions
✅ PASS - MongoDB
✅ PASS - Environment Variables

✅ AMBIENTE VALIDADO - PRONTO PARA EXECUTAR!
```

---

### 5. Executar Scanner

#### Opção A: Script Automatizado (Recomendado)

```bash
# Tornar executável
chmod +x run_real_test.sh

# Executar
./run_real_test.sh
```

#### Opção B: Manual

```bash
# Executar scanner
poetry run python -m guardian_agent.main

# Validar resultados
poetry run python validate_results.py
```

---

### 6. Analisar Resultados

#### Ver Dados no MongoDB

```bash
# Listar collections
mongosh guardian_agent_test --eval "db.getCollectionNames()"

# Ver último state (substitua ACCOUNT_ID)
mongosh guardian_agent_test --eval "
  db.account_ACCOUNT_ID_state.find().sort({timestamp: -1}).limit(1).pretty()
"

# Ver schemas
mongosh guardian_agent_test --eval "
  db.aws_schemas.find({service: 'iam'}).pretty()
"

# Contar recursos
mongosh guardian_agent_test --eval "
  var doc = db.account_ACCOUNT_ID_state.findOne({}, {}, {sort: {timestamp: -1}});
  print('Users:', doc.iam.users.length);
  print('Roles:', doc.iam.roles.length);
  print('Policies:', doc.iam.policies.length);
"
```

---

## 📊 CHECKLIST DE VALIDAÇÃO

### Dados Capturados

- [ ] Users listados corretamente
- [ ] Roles listados corretamente
- [ ] Policies listadas corretamente
- [ ] Groups listados corretamente
- [ ] Account Aliases presente
- [ ] Authorization Details populated

### Enrichments

- [ ] Users têm Tags (se aplicável)
- [ ] Users têm AttachedPolicies
- [ ] Users têm Groups
- [ ] Users têm MFADevices
- [ ] Users têm AccessKeys
- [ ] Roles têm Tags
- [ ] Policies têm Tags
- [ ] Policies têm Versions

### Schemas

- [ ] 11 schemas IAM no MongoDB
- [ ] Schemas têm estrutura correta
- [ ] Campos nullos preenchidos corretamente

---

## 🐛 TROUBLESHOOTING

### Problema: "AccessDenied"

**Causa**: Permissões insuficientes

**Solução**:
```bash
# Verificar permissões
aws iam get-user

# Anexar ReadOnlyAccess policy
aws iam attach-user-policy \
  --user-name guardian-agent-test \
  --policy-arn arn:aws:iam::aws:policy/ReadOnlyAccess
```

---

### Problema: "Connection refused" (MongoDB)

**Causa**: MongoDB não está rodando

**Solução**:
```bash
# Docker
docker start guardian-mongo

# Ou iniciar novo container
docker run -d --name guardian-mongo -p 27017:27017 mongo:latest
```

---

### Problema: "No credentials found"

**Causa**: .env não configurado ou não carregado

**Solução**:
```bash
# Verificar .env existe
ls -la .env

# Verificar conteúdo
cat .env | grep AWS_ACCESS_KEY_ID

# Recarregar
source .env  # Se usando bash direto
```

---

## 📈 ANÁLISE DE PERFORMANCE

### Métricas Esperadas

**Conta Pequena** (< 10 recursos):
- Tempo: 10-30s
- Chamadas API: ~20-30
- Memória: <100MB

**Conta Média** (10-50 recursos):
- Tempo: 30-90s
- Chamadas API: ~50-100
- Memória: <200MB

**Conta Grande** (50+ recursos):
- Tempo: 1-3min
- Chamadas API: 100-300+
- Memória: <500MB

---

## ⚠️ SEGURANÇA

### Boas Práticas

1. ✅ **Usar conta de testes**, não produção
2. ✅ **Temporary credentials** quando possível
3. ✅ **Least privilege** - apenas permissões necessárias
4. ✅ **Não commitar** .env no Git
5. ✅ **Rotacionar** credentials após testes
6. ✅ **Limpar** dados sensíveis do MongoDB

### Limpar Após Testes

```bash
# Limpar MongoDB
mongosh guardian_agent_test --eval "db.dropDatabase()"

# Parar container
docker stop guardian-mongo
docker rm guardian-mongo

# Remover .env (se não for reusar)
rm .env

# Desativar/deletar IAM User de teste (via Console)
```

---

## 🎯 RESULTADOS ESPERADOS

### Sucesso Completo

```
✅ Scanner executou sem erros
✅ Todos os recursos IAM capturados
✅ Enrichments aplicados (tags, policies, etc.)
✅ Dados salvos no MongoDB
✅ Schemas criados corretamente
✅ Performance aceitável (<5min)
```

### Relatório de Teste

Após execução, será gerado:
- `guardian_agent_real_test.log` - Logs completos
- Dados no MongoDB collection `account_XXXX_state`
- Schemas em collection `aws_schemas`
- Relatório de validação (validate_results.py output)

---

## 📞 SUPORTE

### Comandos Úteis

```bash
# Ver logs em tempo real
tail -f guardian_agent_real_test.log

# Verificar uso de memória
ps aux | grep python

# Ver chamadas AWS (se CloudTrail ativo)
aws cloudtrail lookup-events --max-results 50

# Exportar dados do MongoDB
mongosh guardian_agent_test --eval "
  db.account_XXX_state.find().forEach(printjson)
" > mongodb_export.json
```

---

**Pronto para testar?** Execute `./run_real_test.sh` 🚀
