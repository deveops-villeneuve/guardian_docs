---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_e78d75_README"
original_path: "Project_Documentations/03_Testing/Mocks/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/Mocks/README.md`*

---

# 🎭 Prism Mock Server - Guardian Agent

Este diretório documenta a estratégia de mocking usando **Prism** para testes de contrato e integração.

## O que é Prism?

Prism é uma ferramenta da Stoplight que cria mock servers a partir de especificações OpenAPI.

## Estrutura

| Local | Propósito |
|-------|-----------|
| `Project_Documentations/02_Testing/Mocks/` | Documentação (você está aqui) |
| `OSIRIS_MOCK_ENGINE.md` | **NEW**: Documentação do MockSandbox (Go/Osiris) |
| `tests/mocks/prism/` | Scripts e configuração executável (API Mock) |
| `Project_Documentations/schemas/` | OpenAPI specs fonte |

## Instalação

```bash
# NPM (recomendado)
npm install -g @stoplight/prism-cli

# Docker (alternativa)
docker pull stoplight/prism
```

## Uso Rápido

```bash
# Iniciar mock server na porta 4010
cd tests/mocks/prism
./start-prism.sh

# Ou diretamente
prism mock ../../Project_Documentations/schemas/guardian-agent-api-spec.yaml -p 4010
```

## Cenários de Uso

### 1. Testar Go CLI sem API Python
```bash
# Terminal 1: Prism rodando
prism mock api-spec.yaml -p 4010

# Terminal 2: Go CLI apontando para mock
API_URL=http://localhost:4010 ./guardian-cli scan --service ec2
```

### 2. Contract Testing em CI/CD
```yaml
# Jenkinsfile
stage('Contract Tests') {
    steps {
        sh 'prism mock api-spec.yaml -p 4010 &'
        sh 'sleep 3'
        sh 'pytest tests/integration/cli_api --api-url http://localhost:4010'
    }
}
```

### 3. Simular Respostas de Erro
```bash
# Prism suporta --errors para simular falhas
prism mock api-spec.yaml -p 4010 --errors
```

## Arquivos Relacionados

- `PRISM_SCENARIOS.md` - Cenários detalhados de mock
- `guardian-agent-api-spec.yaml` - OpenAPI Spec

## Referências

- [Prism Documentation](https://docs.stoplight.io/docs/prism)
- [OpenAPI Specification](https://swagger.io/specification/)
