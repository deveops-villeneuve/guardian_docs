# Self-Healing Issue Generator - Implementation Plan

## 🎯 Objective

Implement an automated system that creates GitHub Issues from Jenkins test failures, validated by Vertex Oracle and notified via Telegram.

## 📊 GitHub Tracking

- **Milestone**: [#53 - Sprint 51 - Self-Healing Issue Generator](https://github.com/deveops-villeneuve/guardian_agent_enterprise/milestone/53)
- **Issue**: [#456 - feat(self-healing): Implementar gerador automático de Issues](https://github.com/deveops-villeneuve/guardian_agent_enterprise/issues/456)

---

## Proposed Changes

### Self-Healing Core

#### [NEW] [issue_generator.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/self_healing/issue_generator.py)

Main script that:

1. Parses JUnit XML artifacts from Jenkins
2. Identifies failed tests with details
3. Calls Vertex Oracle for analysis
4. Creates GitHub Issues via `gh` CLI
5. Adds to Milestone and Project Board
6. Sends Telegram notification with links

```python
# Core functionality
class IssueGenerator:
    def parse_junit_artifacts(build_url) -> List[TestFailure]
    def analyze_with_vertex(failures) -> List[AnalyzedFailure]
    def create_github_issues(analyzed) -> List[Issue]
    def notify_telegram(issues) -> None
```

---

#### [MODIFY] [Jenkinsfile.e2e-osi-layers](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/pipelines/Jenkinsfile.e2e-osi-layers)

Add post-failure action to trigger issue generation:

```groovy
post {
    failure {
        sh '''
            python3 jenkins/core/self_healing/issue_generator.py \
                --build-url "${BUILD_URL}" \
                --milestone "Sprint 51 - Self-Healing Issue Generator"
        '''
    }
}
```

---

### Integration Components

#### [NEW] [test_failure.py](file:///home/villeneuve/Documentos/Github/guardian_agent_enterprise/jenkins/core/self_healing/test_failure.py)

Data models for test failures:

```python
@dataclass
class TestFailure:
    test_name: str
    class_name: str
    layer: str
    error_message: str
    stack_trace: str
    duration: float
```

---

## Verification Plan

### Automated Tests

```bash
# Run issue generator tests
poetry run pytest tests/unit/jenkins/core/self_healing/ -v

# Integration test with mock JUnit
python3 jenkins/core/self_healing/issue_generator.py --dry-run --test-data
```

### Manual Verification

1. Trigger a failing build
2. Verify Issue created in GitHub
3. Verify Telegram notification received
4. Verify Issue appears in IDE

---

## Flow Diagram

```mermaid
sequenceDiagram
    participant J as Jenkins
    participant V as Vertex Oracle
    participant G as GitHub
    participant T as Telegram
    participant I as IDE

    J->>J: Build fails with test errors
    J->>V: Send JUnit XML for analysis
    V->>V: Analyze failures
    V->>G: Create Issues via gh CLI
    G->>G: Add to Milestone & Project
    G->>T: Send notification with links
    T->>I: Developer sees Issue in IDE
```
