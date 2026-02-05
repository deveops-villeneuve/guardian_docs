---
codex: Guardian Agent Enterprise
volume: "Vol_12_Historical_Archives"
volume_title: "Arquivos Históricos"
chapter_id: "Ch_b4dcb6_PHASE_2_2_IMPLEMENTATION_PLAN"
original_path: "Project_Documentations/13_Historical/PHASE_2_2_IMPLEMENTATION_PLAN.md"
migration_date: "2026-01-31"
---

# Phase 2 2 Implementation Plan

> *From 🏛️ Arquivos Históricos | Source: `Project_Documentations/13_Historical/PHASE_2_2_IMPLEMENTATION_PLAN.md`*

---

# Phase 2.2: Test Co-location - Implementation Plan

## 🎯 Objetivo

Migrar todos os testes de `tests/unit/src/` para `src/.../tests/` (co-located), facilitando manutenção e permitindo atingir 85% de cobertura conforme roadmap TO-BE.

---

## 📊 Estado Atual vs Meta

| Aspecto | AS-IS | TO-BE (Phase 2.2) |
|---------|-------|-------------------|
| **Localização** | `tests/unit/src/guardian_agent/` | `src/guardian_agent/.../tests/` |
| **Navegação** | Difícil (2 árvores separadas) | Fácil (testes ao lado do código) |
| **Manutenção** | Testes ficam obsoletos | Testes sempre visíveis |
| **Imports** | Complexos (../../..) | Simples (relativos curtos) |
| **Cobertura** | 50% | Meta: 85% |

---

## 🔍 Análise do Problema

### Estrutura Atual (Desacoplada)
```
tests/unit/src/
├── api/
│   └── test_endpoints.py
├── guardian_agent/
│   ├── scanner/
│   │   └── test_ec2_scanner.py
│   └── ai_agent/
│       └── test_anomaly_detector.py
└── mcp/
    └── test_mcp_server.py
```

### Estrutura Meta (Co-located)
```
src/
├── api/
│   ├── endpoints.py
│   └── tests/
│       └── test_endpoints.py
├── guardian_agent/
│   ├── scanner/
│   │   ├── compute/
│   │   │   ├── ec2.py
│   │   │   └── tests/
│   │   │       └── test_ec2.py
│   └── ai_agent/
│       ├── anomaly_detector.py
│       └── tests/
│           └── test_anomaly_detector.py
└── mcp/
    ├── mcp_server.py
    └── tests/
        └── test_mcp_server.py
```

---

## 🛠️ Solução: Script de Migração Automatizada

### `scripts/migrate_tests_colocation.py`

**Funcionalidades**:

1. **Descoberta de Testes**
   - Scan recursivo de `tests/unit/src/`
   - Identifica todos os arquivos `test_*.py`

2. **Análise de Imports**
   ```python
   # Analisa imports para descobrir código testado
   from guardian_agent.scanner.ec2 import EC2Scanner
   # → Destino: src/guardian_agent/scanner/tests/
   ```

3. **Mapeamento Inteligente**
   - Testes de módulo → `src/module/tests/`
   - Testes de package → `src/package/tests/`
   - Testes de composite → `src/.../cluster/tests/`

4. **Migração de Arquivos**
   - Cria pasta `tests/` se não existir
   - Move arquivo de teste
   - Adiciona `__init__.py` em `tests/`

5. **Correção de Imports**
   ```python
   # ANTES (em tests/unit/src/guardian_agent/scanner/)
   from guardian_agent.scanner.ec2 import EC2Scanner

   # DEPOIS (em src/guardian_agent/scanner/tests/)
   from ..ec2 import EC2Scanner
   ```

6. **Validação**
   - Executa `pytest` no arquivo migrado
   - Verifica se ainda passa
   - Rollback se falhar

---

## 📋 Estratégia de Execução

### Fase 1: Preparação (30min)
- [x] Criar script `migrate_tests_colocation.py`
- [ ] Criar backup de `tests/unit/`
- [ ] Criar branch `feature/phase-2-2-test-colocation`

### Fase 2: Migração Piloto (1h)
- [ ] Migrar 1 módulo pequeno (ex: `api/`)
- [ ] Validar que testes passam
- [ ] Ajustar script se necessário
- [ ] Commit piloto

### Fase 3: Migração em Lote (2-3h)
- [ ] Migrar por categoria:
  - [ ] `api/` (6 arquivos)
  - [ ] `mcp/` (7 arquivos)
  - [ ] `guardian_agent/scanner/` (20 arquivos)
  - [ ] `guardian_agent/ai_agent/` (4 arquivos)
  - [ ] `guardian_agent/analyzer/` (múltiplos)
- [ ] Validar cada lote
- [ ] Commit incremental

### Fase 4: Atualização de Configurações (30min)
- [ ] Atualizar `pytest.ini` ou `pyproject.toml`
- [ ] Atualizar Jenkins jobs (`TARGET_PATH`)
- [ ] Atualizar `.github/workflows/` se aplicável
- [ ] Atualizar documentação

### Fase 5: Limpeza (15min)
- [ ] Remover `tests/unit/src/` vazio
- [ ] Executar suite completa de testes
- [ ] Verificar cobertura não diminuiu
- [ ] Criar PR

---

## 🔧 Detalhes Técnicos

### Algoritmo de Correção de Imports

```python
def fix_imports(test_file_path, source_file_path):
    """
    Corrige imports relativos baseado na nova localização.

    Exemplo:
    - test_file: src/guardian_agent/scanner/tests/test_ec2.py
    - source_file: src/guardian_agent/scanner/ec2.py
    - Import original: from guardian_agent.scanner.ec2 import EC2Scanner
    - Import corrigido: from ..ec2 import EC2Scanner
    """
    # Calcula níveis de .. necessários
    test_depth = len(Path(test_file_path).parent.parts)
    source_depth = len(Path(source_file_path).parent.parts)

    # Determina caminho relativo
    relative_levels = test_depth - source_depth
    relative_prefix = "../" * relative_levels

    # Substitui imports absolutos por relativos
    # ...
```

### Estrutura do Script

```python
class TestMigrator:
    def __init__(self, dry_run=True):
        self.dry_run = dry_run
        self.migrations = []

    def discover_tests(self) -> List[Path]:
        """Encontra todos os test_*.py"""

    def analyze_imports(self, test_file: Path) -> Path:
        """Descobre qual código está sendo testado"""

    def determine_destination(self, test_file: Path, source_file: Path) -> Path:
        """Calcula destino: src/.../tests/"""

    def migrate_file(self, test_file: Path, destination: Path):
        """Move arquivo e cria estrutura"""

    def fix_imports(self, test_file: Path):
        """Corrige imports para relativos"""

    def validate_migration(self, test_file: Path) -> bool:
        """Executa pytest e verifica"""

    def rollback(self, test_file: Path):
        """Desfaz migração se falhar"""

    def run(self):
        """Executa migração completa"""
```

---

## ⚠️ Riscos e Mitigações

| Risco | Probabilidade | Impacto | Mitigação |
|-------|---------------|---------|-----------|
| Imports quebrados | Alta | Alto | Validação automática + rollback |
| Testes falhando | Média | Alto | Migração incremental + commits |
| Jenkins desconfigurado | Baixa | Médio | Atualizar `TARGET_PATH` após migração |
| Conflitos de merge | Baixa | Baixo | Branch dedicado + PR rápido |

---

## ✅ Critérios de Sucesso

1. **100% dos testes migrados** para `src/.../tests/`
2. **0 testes falhando** após migração
3. **Cobertura mantida** ou aumentada
4. **Jenkins jobs atualizados** e funcionando
5. **Documentação atualizada** (AS-IS, README)

---

## 📈 Benefícios Esperados

### Imediatos
- ✅ Testes ao lado do código (navegação fácil)
- ✅ Imports mais simples
- ✅ Estrutura alinhada com TO-BE

### Médio Prazo
- ✅ Facilita atingir 85% cobertura
- ✅ Desenvolvedores criam mais testes
- ✅ Testes não ficam obsoletos

### Longo Prazo
- ✅ Fundação para Test Pyramid
- ✅ Preparação para Multi-Cloud
- ✅ Qualidade enterprise-grade

---

## 🚀 Próximos Passos

1. **Aprovar este plano**
2. **Criar script de migração**
3. **Executar migração piloto**
4. **Migração completa**
5. **Atualizar configurações**
6. **Criar PR**

---

**Estimativa Total**: 4-6 horas
**Risco**: Médio (mitigado por automação)
**Impacto**: Alto (crítico para TO-BE)
**Prioridade**: 🔴 Alta

---

**Status**: Aguardando aprovação para iniciar
**Responsável**: Antigravity AI + Villeneuve
**Data**: 2025-12-20
