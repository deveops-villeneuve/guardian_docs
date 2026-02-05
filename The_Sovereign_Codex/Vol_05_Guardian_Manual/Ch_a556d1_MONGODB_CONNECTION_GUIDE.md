---
codex: Guardian Agent Enterprise
volume: "Vol_05_Guardian_Manual"
volume_title: "O Manual do Guardião"
chapter_id: "Ch_a556d1_MONGODB_CONNECTION_GUIDE"
original_path: "Project_Documentations/09_Guides/MONGODB_CONNECTION_GUIDE.md"
migration_date: "2026-01-31"
---

# Mongodb Connection Guide

> *From 📓 O Manual do Guardião | Source: `Project_Documentations/09_Guides/MONGODB_CONNECTION_GUIDE.md`*

---

# 🍃 Guia de Conexão ao MongoDB - Guardian Agent Enterprise

## 📋 Informações de Conexão

| Propriedade | Valor |
|-------------|-------|
| **Container** | `guardian-mongodb` |
| **Porta** | `27017` |
| **Database** | `aws_guardian` |
| **Usuário** | `admin` |
| **Senha** | `guardian_enterprise_2025` |
| **URI** | `mongodb://admin:guardian_enterprise_2025@localhost:27017/` |

---

## 🔧 MÉTODO 1: Mongo Shell (Linha de Comando)

### Acesso Básico

```bash
# Entrar no container e abrir mongo shell
podman exec -it guardian-mongodb mongo
```

### Com Autenticação

```bash
# Conectar com autenticação direta
podman exec -it guardian-mongodb mongo \
  -u admin \
  -p guardian_enterprise_2025 \
  --authenticationDatabase admin
```

### Conectar Diretamente na Database

```bash
# Conectar direto na database aws_guardian
podman exec -it guardian-mongodb mongo aws_guardian \
  -u admin \
  -p guardian_enterprise_2025 \
  --authenticationDatabase admin
```

### Comandos Úteis no Mongo Shell

```javascript
// Mostrar databases
show dbs

// Usar database
use aws_guardian

// Listar coleções
show collections

// Ver documentos de uma coleção
db.account_states.find().pretty()

// Contar documentos
db.account_states.count()

// Consultar documento específico
db.account_states.findOne({account_id: "846547320482"})

// Inserir documento
db.test.insertOne({name: "test", value: 123})

// Atualizar documento
db.account_states.updateOne(
  {account_id: "846547320482"},
  {$set: {last_scan: new Date()}}
)

// Deletar documento
db.test.deleteOne({name: "test"})

// Sair
exit
```

---

## 🐍 MÉTODO 2: Python (Recomendado)

### Conexão Básica

```python
from pymongo import MongoClient

# Conectar
client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")

# Selecionar database
db = client["aws_guardian"]

# Listar coleções
print(db.list_collection_names())

# Fechar conexão
client.close()
```

### Consultar Dados

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Consultar um documento
account = db["account_states"].find_one({"account_id": "846547320482"})
print(account)

# Consultar múltiplos documentos
for run in db["guardian_runs"].find().limit(5):
    print(run)

# Consultar com filtros
drifts = db["drifts"].find({
    "account_id": "846547320482",
    "severity": "high"
})

client.close()
```

### Inserir Dados

```python
from pymongo import MongoClient
from datetime import datetime

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Inserir um documento
result = db["test_collection"].insert_one({
    "name": "test",
    "timestamp": datetime.utcnow(),
    "value": 123
})

print(f"Inserted ID: {result.inserted_id}")

client.close()
```

### Atualizar Dados

```python
from pymongo import MongoClient
from datetime import datetime

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Atualizar um documento
result = db["account_states"].update_one(
    {"account_id": "846547320482"},
    {"$set": {"last_scan": datetime.utcnow()}}
)

print(f"Modified count: {result.modified_count}")

client.close()
```

### Linha de Comando Python

```bash
# Listar databases
python -c "from pymongo import MongoClient; \
client = MongoClient('mongodb://admin:guardian_enterprise_2025@localhost:27017/'); \
print(client.list_database_names())"

# Listar coleções
python -c "from pymongo import MongoClient; \
client = MongoClient('mongodb://admin:guardian_enterprise_2025@localhost:27017/'); \
print(client['aws_guardian'].list_collection_names())"

# Consultar documento
python -c "from pymongo import MongoClient; \
client = MongoClient('mongodb://admin:guardian_enterprise_2025@localhost:27017/'); \
print(client['aws_guardian']['account_states'].find_one({'account_id': '846547320482'}))"
```

---

## 🌐 MÉTODO 3: Mongo Express (Interface Web)

### 1. Iniciar Mongo Express

```bash
# Iniciar o serviço
podman-compose --profile tools up -d mongo-express

# Verificar se está rodando
podman ps | grep mongo-express
```

### 2. Acessar no Navegador

- **URL:** http://localhost:8081
- **Usuário:** `admin`
- **Senha:** `admin`

### 3. Navegação

1. Na página inicial, clique em `aws_guardian`
2. Veja todas as coleções disponíveis
3. Clique em qualquer coleção para ver os documentos
4. Use a interface para:
   - Ver documentos
   - Editar documentos
   - Deletar documentos
   - Adicionar novos documentos
   - Executar queries

### 4. Parar Mongo Express

```bash
podman-compose --profile tools stop mongo-express
```

---

## 📊 MÉTODO 4: Comandos Úteis do Container

### Gerenciamento do Container

```bash
# Ver status do container
podman ps | grep mongodb

# Ver logs
podman logs guardian-mongodb

# Ver logs em tempo real
podman logs -f guardian-mongodb

# Estatísticas do container
podman stats guardian-mongodb --no-stream

# Informações detalhadas
podman inspect guardian-mongodb

# Parar container
podman stop guardian-mongodb

# Iniciar container
podman start guardian-mongodb

# Reiniciar container
podman restart guardian-mongodb
```

### Consultas Rápidas

```bash
# Listar todas as databases
podman exec guardian-mongodb mongo --quiet \
  --eval "db.adminCommand('listDatabases')" \
  -u admin -p guardian_enterprise_2025 --authenticationDatabase admin

# Listar coleções
podman exec guardian-mongodb mongo aws_guardian --quiet \
  --eval "db.getCollectionNames()" \
  -u admin -p guardian_enterprise_2025 --authenticationDatabase admin

# Contar documentos
podman exec guardian-mongodb mongo aws_guardian --quiet \
  --eval "db.account_states.count()" \
  -u admin -p guardian_enterprise_2025 --authenticationDatabase admin

# Ver um documento
podman exec guardian-mongodb mongo aws_guardian --quiet \
  --eval "printjson(db.account_states.findOne())" \
  -u admin -p guardian_enterprise_2025 --authenticationDatabase admin

# Estatísticas da database
podman exec guardian-mongodb mongo aws_guardian --quiet \
  --eval "printjson(db.stats())" \
  -u admin -p guardian_enterprise_2025 --authenticationDatabase admin
```

---

## 💾 MÉTODO 5: Backup e Restore

### Fazer Backup

```bash
# Backup completo da database aws_guardian
podman exec guardian-mongodb mongodump \
  --username admin \
  --password guardian_enterprise_2025 \
  --authenticationDatabase admin \
  --db aws_guardian \
  --out /tmp/backup

# Copiar backup para o host
podman cp guardian-mongodb:/tmp/backup ./mongodb_backup
```

### Restaurar Backup

```bash
# Copiar backup para o container
podman cp ./mongodb_backup guardian-mongodb:/tmp/restore

# Restaurar database
podman exec guardian-mongodb mongorestore \
  --username admin \
  --password guardian_enterprise_2025 \
  --authenticationDatabase admin \
  --db aws_guardian \
  /tmp/restore/aws_guardian
```

### Backup Específico de Coleção

```bash
# Backup de uma coleção específica
podman exec guardian-mongodb mongodump \
  --username admin \
  --password guardian_enterprise_2025 \
  --authenticationDatabase admin \
  --db aws_guardian \
  --collection account_states \
  --out /tmp/backup_collection
```

---

## 🔍 Exemplos de Queries Avançadas

### Python - Queries Avançadas

```python
from pymongo import MongoClient
from datetime import datetime, timedelta

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Consulta com agregação
pipeline = [
    {"$match": {"status": "active"}},
    {"$group": {"_id": "$environment", "count": {"$sum": 1}}}
]
results = list(db["account_states"].aggregate(pipeline))

# Consulta com filtro de data
yesterday = datetime.utcnow() - timedelta(days=1)
recent_runs = db["guardian_runs"].find({
    "timestamp": {"$gte": yesterday}
}).sort("timestamp", -1)

# Consulta com projeção (selecionar campos)
accounts = db["account_states"].find(
    {},
    {"account_id": 1, "account_name": 1, "environment": 1}
)

# Atualização em massa
result = db["resources"].update_many(
    {"account_id": "846547320482"},
    {"$set": {"updated_at": datetime.utcnow()}}
)

client.close()
```

---

## 🎯 Exemplos Práticos

### Verificar Status do Guardian Agent

```python
from pymongo import MongoClient
from datetime import datetime

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

# Última execução
last_run = db["guardian_runs"].find_one(sort=[("timestamp", -1)])
if last_run:
    print(f"Última execução: {last_run['timestamp']}")
    print(f"Status: {last_run['status']}")
    print(f"Drifts detectados: {last_run.get('drifts_detected', 0)}")

# Estatísticas gerais
total_resources = db["resources"].count_documents({})
total_drifts = db["drifts"].count_documents({"resolved": False})
print(f"\nRecursos monitorados: {total_resources}")
print(f"Drifts não resolvidos: {total_drifts}")

client.close()
```

### Listar Drifts Não Resolvidos

```python
from pymongo import MongoClient

client = MongoClient("mongodb://admin:guardian_enterprise_2025@localhost:27017/")
db = client["aws_guardian"]

drifts = db["drifts"].find({"resolved": False}).sort("detected_at", -1)

print("Drifts não resolvidos:")
for drift in drifts:
    print(f"  • {drift.get('resource_id')} - {drift.get('drift_type')} - {drift.get('detected_at')}")

client.close()
```

---

## 🚨 Troubleshooting

### Problema: Não consegue conectar

```bash
# Verificar se container está rodando
podman ps | grep mongodb

# Se não estiver, iniciar
podman start guardian-mongodb

# Verificar logs para erros
podman logs guardian-mongodb --tail 50
```

### Problema: Erro de autenticação

```bash
# Verificar credenciais
podman exec guardian-mongodb mongo admin \
  --eval "db.auth('admin', 'guardian_enterprise_2025')"

# Deve retornar: 1 (sucesso)
```

### Problema: Database não aparece

```bash
# Recriar database
cd /home/villeneuve/Documentos/GitHub/AWS_Scanner
source .venv/bin/activate
python create_mongodb_database.py
```

---

## 📚 Recursos Adicionais

### Documentação Oficial

- [MongoDB Manual](https://docs.mongodb.com/manual/)
- [PyMongo Documentation](https://pymongo.readthedocs.io/)
- [Mongo Shell Commands](https://docs.mongodb.com/manual/reference/mongo-shell/)

### Scripts Úteis

- `create_mongodb_database.py` - Criar/recriar database
- `test_guardian_setup.py` - Testar conexão e configuração

---

**Guardian Agent Enterprise** - MongoDB Connection Guide
Versão: 1.0 | Data: 2025-10-23
