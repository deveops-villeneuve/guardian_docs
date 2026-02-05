# Isis Plan Integration Tests

Testes de integração do Isis Plan - validação da ponte Python ↔ Go Mock Server.

## Cobertura

- **Python Scanner → Go Mock Server**: Validação de comunicação
- **IAM, EC2, S3, Lambda, DynamoDB Scanners**: Testes de scanners específicos
- **Mock Server Lifecycle**: Gerenciamento de ciclo de vida do servidor
- **Chaos Engineering Integration**: Integração com chaos engineering

## Testes

### `test_isis_bridge.py`

- Testes do bridge Python ↔ Go Mock Server
- Validação de comunicação básica

### `test_isis_full_validation.py`

- `test_iam_scanner_against_mock`: IAM scanner vs Mock
- `test_ec2_scanner_against_mock`: EC2 scanner vs Mock
- `test_s3_scanner_against_mock`: S3 scanner vs Mock
- `test_lambda_scanner_against_mock`: Lambda scanner vs Mock
- `test_dynamodb_scanner_against_mock`: DynamoDB scanner vs Mock

## Configuração

```bash
# Variáveis de ambiente
export GUARDIAN_MOCK_MODE="true"
export GUARDIAN_MOCK_PORT="8095"
```

## Execução

```bash
# Executar todos os testes do Isis Plan
poetry run pytest tests/integration/isis_plan/ -v

# Executar validação completa
poetry run pytest tests/integration/isis_plan/test_isis_full_validation.py -v
```

## Arquitetura

```
Python Scanner → SessionManager → Go Mock Server (port 8095)
                                        ↓
                                  Chaos Rules
                                  Mock Responses
```
