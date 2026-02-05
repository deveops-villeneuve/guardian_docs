---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_c01840_README"
original_path: "Project_Documentations/03_Testing/02_e2e/README.md"
migration_date: "2026-01-31"
---

# Readme

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/02_e2e/README.md`*

---

# End-to-End (E2E) Tests for Guardian Agent Enterprise

This directory contains comprehensive end-to-end tests that validate the complete Guardian Agent scanning pipeline with real AWS infrastructure.

## 🎯 Overview

The E2E tests verify:
- Complete scanner functionality across AWS services (EC2, S3, IAM, Lambda)
- Integration between scanners, orchestrator, and database components
- Compliance calculation accuracy with real resource data
- End-to-end pipeline execution and error handling
- GitHub Actions CI/CD integration

## 📁 Structure

```
tests/e2e/
├── README.md                           # This documentation
├── test_full_pipeline.py               # Main E2E test suite (10 tests)
├── setup_e2e_infrastructure.sh         # Infrastructure setup script
├── cleanup_e2e_infrastructure.sh       # Cleanup script
├── pytest.ini                         # E2E-specific pytest configuration
├── terraform/                          # Infrastructure as Code
│   ├── main.tf                        # Terraform resources for testing
│   └── variables.tf                   # Terraform variables
└── .env.test                          # Generated test configuration
```

## 🚀 Quick Start

### Prerequisites

1. **AWS Credentials**: Configured AWS CLI with appropriate permissions
2. **Python Environment**: Poetry and Python 3.10+
3. **MongoDB**: Local instance or cloud connection

### Setup

1. **Configure AWS credentials**:
   ```bash
   aws configure
   # or set environment variables:
   export AWS_ACCESS_KEY_ID="your-key"
   export AWS_SECRET_ACCESS_KEY="your-secret"
   export AWS_DEFAULT_REGION="us-east-1"
   ```

2. **Run setup script**:
   ```bash
   ./tests/e2e/setup_e2e_infrastructure.sh
   ```

3. **Install dependencies**:
   ```bash
   poetry install
   ```

### Running E2E Tests

#### Run All E2E Tests
```bash
poetry run pytest tests/e2e/ -v -m e2e
```

#### Run Specific Test Suites
```bash
# EC2 scanner tests
poetry run pytest tests/e2e/test_full_pipeline.py::TestEC2E2EScanning -v

# S3 scanner tests
poetry run pytest tests/e2e/test_full_pipeline.py::TestS3E2EScanning -v

# IAM scanner tests
poetry run pytest tests/e2e/test_full_pipeline.py::TestIAME2EScanning -v

# Lambda scanner tests
poetry run pytest tests/e2e/test_full_pipeline.py::TestLambdaE2EScanning -v

# Multi-service integration tests
poetry run pytest tests/e2e/test_full_pipeline.py::TestMultiServiceIntegration -v
```

#### Run with Specific Options
```bash
# With timeout and detailed output
poetry run pytest tests/e2e/ -v -m e2e --timeout=1800 --tb=long

# Generate coverage report
poetry run pytest tests/e2e/ -v -m e2e --cov=src/guardian_agent --cov-report=html
```

## 🧪 Test Suite Breakdown

### 1. EC2 E2E Tests (2 tests)
- **`test_ec2_full_scan_basic`**: Validates complete EC2 scanning functionality
- **`test_ec2_compliance_calculation`**: Tests compliance score calculation integration

### 2. S3 E2E Tests (2 tests)
- **`test_s3_full_scan_basic`**: Validates S3 bucket scanning and statistics
- **`test_s3_security_validation`**: Tests security validation and compliance

### 3. IAM E2E Tests (2 tests)
- **`test_iam_full_scan_basic`**: Validates IAM resource scanning
- **`test_iam_credential_report`**: Tests credential report generation

### 4. Lambda E2E Tests (2 tests)
- **`test_lambda_full_scan_basic`**: Validates Lambda function scanning
- **`test_lambda_compliance_analysis`**: Tests compliance analysis and statistics

### 5. Multi-Service Integration (2 tests)
- **`test_orchestrator_full_pipeline`**: Tests complete orchestrator workflow
- **`test_compliance_calculator_integration`**: Tests compliance calculator integration

## ⚙️ Configuration

### Environment Variables

Required:
- `AWS_ACCESS_KEY_ID`: AWS access key
- `AWS_SECRET_ACCESS_KEY`: AWS secret key
- `AWS_DEFAULT_REGION`: AWS region (default: us-east-1)

Optional:
- `AWS_SESSION_TOKEN`: For temporary credentials
- `MONGO_URI`: MongoDB connection string (default: mongodb://localhost:27017/)
- `DB_NAME`: Database name for testing (default: guardian_agent_e2e_test)

### Test Configuration

The setup script generates `tests/e2e/.env.test` with these settings:
```bash
AWS_DEFAULT_REGION=us-east-1
MONGO_URI=mongodb://localhost:27017/
DB_NAME=guardian_agent_e2e_test
TEST_REGIONS=us-east-1,us-west-2
TEST_TIMEOUT=1800
```

## 🏗️ Infrastructure as Code

### Terraform Resources

The `terraform/` directory contains minimal AWS resources for testing:
- **S3 Bucket**: For S3 scanner testing
- **VPC**: For EC2 networking components
- **Security Groups**: For EC2 security testing
- **IAM Role**: For IAM scanner testing

### Infrastructure Management

```bash
# Initialize and deploy test infrastructure
cd tests/e2e/terraform
terraform init
terraform plan
terraform apply

# Cleanup infrastructure
terraform destroy
```

## 🚀 CI/CD Integration

### GitHub Actions

The `.github/workflows/e2e-tests.yml` workflow:
- Runs on push/PR to main/develop branches
- Tests in matrix across different service suites
- Generates artifacts with test results and coverage
- Provides comprehensive test summary

### Secrets Required

Configure these repository secrets:
- `AWS_ACCESS_KEY_ID`: AWS access key for CI
- `AWS_SECRET_ACCESS_KEY`: AWS secret key for CI
- `AWS_SESSION_TOKEN`: (Optional) for temporary credentials

## 🧹 Cleanup

### Automatic Cleanup

Run the cleanup script to remove test resources:
```bash
./tests/e2e/cleanup_e2e_infrastructure.sh
```

### Manual Cleanup

If needed, manually clean up:
1. **S3 Buckets**: Delete buckets with `guardian-agent-e2e-` prefix
2. **Terraform**: Run `terraform destroy` in `terraform/` directory
3. **MongoDB**: Drop `guardian_agent_e2e_test` database

## 📊 Test Results and Artifacts

### Local Execution
- **Coverage Reports**: HTML and XML reports in `htmlcov/`
- **JUnit XML**: Test results in `junit.xml`
- **Logs**: Detailed console output with scan results

### CI/CD Execution
- **Artifacts**: Test results, coverage reports, and summaries
- **Matrix Reports**: Separate results for each service suite
- **Summary Report**: Combined E2E test summary

## ⚠️ Important Notes

### Cost Management
- E2E tests use existing AWS resources when possible
- Minimal test infrastructure is created and cleaned up automatically
- Monitor AWS costs during extended testing periods

### Rate Limiting
- Tests include appropriate delays to respect AWS API limits
- Sequential execution prevents overwhelming AWS APIs
- Retry logic handles transient failures

### Security
- Use dedicated AWS credentials for testing (not production)
- Test resources are tagged appropriately for identification
- Cleanup procedures ensure no test data persistence

## 🔍 Troubleshooting

### Common Issues

1. **AWS Credentials Not Found**:
   ```bash
   aws configure
   aws sts get-caller-identity  # Verify credentials
   ```

2. **MongoDB Connection Issues**:
   ```bash
   # Check MongoDB status
   systemctl status mongod
   # Or use cloud MongoDB URI
   export MONGO_URI="mongodb+srv://..."
   ```

3. **Test Timeouts**:
   ```bash
   # Increase timeout
   pytest tests/e2e/ --timeout=3600
   ```

4. **Resource Cleanup Issues**:
   ```bash
   # Force cleanup
   ./tests/e2e/cleanup_e2e_infrastructure.sh --force
   ```

### Debug Mode

Run tests with debug output:
```bash
poetry run pytest tests/e2e/ -v -s --tb=long --log-cli-level=DEBUG
```

## 📈 Extending E2E Tests

### Adding New Test Cases

1. **Create test method** in appropriate test class
2. **Use pytest.mark.e2e** marker
3. **Follow naming convention**: `test_<feature>_<scenario>`
4. **Add proper assertions** for validation

### Adding New Services

1. **Create new test class** following existing patterns
2. **Add to GitHub Actions** matrix configuration
3. **Update Terraform** if additional infrastructure needed
4. **Document in README** with usage examples

## 📞 Support

For issues with E2E tests:
1. Check this README and troubleshooting section
2. Review GitHub Actions logs for CI/CD issues
3. Validate AWS credentials and permissions
4. Ensure all prerequisites are met

---

**Note**: E2E tests are designed to validate the complete Guardian Agent pipeline with real AWS infrastructure. They provide the highest level of confidence in system functionality and integration.
