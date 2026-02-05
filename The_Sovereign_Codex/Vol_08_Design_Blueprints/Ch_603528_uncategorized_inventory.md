---
codex: Guardian Agent Enterprise
volume: "Vol_08_Design_Blueprints"
volume_title: "Plantas de Design"
chapter_id: "Ch_603528_uncategorized_inventory"
original_path: "Project_Documentations/05_Design/uncategorized_inventory.md"
migration_date: "2026-01-31"
---

# Uncategorized Inventory

> *From 📐 Plantas de Design | Source: `Project_Documentations/05_Design/uncategorized_inventory.md`*

---

# Uncategorized Scanners Inventory

**Total Files:** 129
**Analysis Date:** 2025-12-18

## 1. Compute & Containers
| Filename | Target Category | Notes |
|:---|:---|:---|
| `ecr_scanner.py` | `containers/ecr` | **Huge file** (20KB) - Needs urgent split. |
| `ecrpublic_scanner.py` | `containers/ecr_public` | |
| `proton_scanner.py` | `containers/proton` | |
| `apprunner_scanner.py` | `compute/apprunner` | (If exists, otherwise create) |
| `braket_scanner.py` | `compute/braket` | Quantum computing |
| `parallelcomputingservice_scanner.py` | `compute/hpc` | |

## 2. Developer Tools
| Filename | Target Category |
|:---|:---|
| `codecatalyst_scanner.py` | `developer_tools/codecatalyst` |
| `fis_scanner.py` | `developer_tools/fis` | Fault Injection |
| `resiliencehub_scanner.py` | `developer_tools/resiliencehub` |
| `robomaker_scanner.py` | `developer_tools/robomaker` |

## 3. Management & Governance (Billing/Cost)
| Filename | Target Category |
|:---|:---|
| `billing_scanner.py` | `management/billing` |
| `billingconductor_scanner.py` | `management/billing_conductor` |
| `costexplorer_scanner.py` | `management/cost_explorer` |
| `cur_scanner.py` | `management/cur` | Cost & Usage Reports |
| `savingsplans_scanner.py` | `management/savings_plans` |
| `servicequotas_scanner.py` | `management/service_quotas` |
| `licensemanager_scanner.py` | `management/license_manager` |
| `account_scanner.py` | `management/account` |
| `auditmanager_scanner.py` | `management/audit_manager` |

## 4. Application Integration
| Filename | Target Category |
|:---|:---|
| `sns_scanner.py` | `app_integration/sns` |
| `sqs_scanner.py` | `app_integration/sqs` |
| `eventbridge_scanner.py` | `app_integration/eventbridge` |
| `mq_scanner.py` | `app_integration/mq` |
| `sfn_scanner.py` | `app_integration/step_functions` |
| `swf_scanner.py` | `app_integration/swf` |

## 5. Security, Identity & Compliance
| Filename | Target Category |
|:---|:---|
| `sts_scanner.py` | `security/sts` |
| `accessanalyzer_scanner.py` | `security/access_analyzer` |
| `cloudhsm_scanner.py` | `security/cloudhsm` |
| `paymentcryptography_scanner.py` | `security/payment_crypto` |
| `verifiedpermissions_scanner.py` | `security/verified_permissions` |

## 6. Business Applications
| Filename | Target Category |
|:---|:---|
| `ses_scanner.py` | `business/ses` |
| `chatbot_scanner.py` | `business/chatbot` |
| `supplychain_scanner.py` | `business/supply_chain` |

---

## 🚀 Migration Plan (Sprint 1)

**Focus**: `management` (Cost/Billing) and `app_integration` (SNS/SQS).
**Rationale**: These are high-value, relatively simple scanners to practice the Composite migration.

**Batch 1 Targets (First 10):**
1.  `billing_scanner.py`
2.  `costexplorer_scanner.py`
3.  `sns_scanner.py`
4.  `sqs_scanner.py`
5.  `eventbridge_scanner.py`
6.  `servicequotas_scanner.py`
7.  `account_scanner.py`
8.  `licensemanager_scanner.py`
9.  `ecr_scanner.py` (Complexity: High) -> **DEFER** to separate task.
10. `sts_scanner.py`
