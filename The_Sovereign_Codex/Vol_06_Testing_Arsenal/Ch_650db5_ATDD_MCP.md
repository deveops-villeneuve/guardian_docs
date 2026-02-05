---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_650db5_ATDD_MCP"
original_path: "Project_Documentations/03_Testing/00_unit/ATDD_MCP.md"
migration_date: "2026-01-31"
---

# Atdd Mcp

> *From 🧪 Arsenal de Testes | Source: `Project_Documentations/03_Testing/00_unit/ATDD_MCP.md`*

---

# ATDD Specifications for MCP Module

## Overview
This document outlines the ATDD scenarios for the `src/mcp` (Model Context Protocol) module.
This module enables the Guardian Agent to communicate with LLMs, providing tools for resource analysis, findings summarization, and reporting.

## Files Covered
- `src/mcp/server.py`
- `src/mcp/config.py`
- `src/mcp/utils/client.py`
- `src/mcp/utils/cache.py`
- `src/mcp/utils/summarizer.py`
- `src/mcp/utils/batch_operations.py`

## Server Operations (`server.py`)

### `scan_aws_resources`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MCP-SRV-01 | Scan Request | Valid service list | `scan_aws_resources` called | Triggers scan, returns standardized JSON report |
| MCP-SRV-02 | Empty Scan | Empty service list | `scan_aws_resources` called | Returns error or instructions to specify services |

## Intelligent Caching (`utils/cache.py`)

### `IntelligentCache.get` / `set`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MCP-CACHE-01 | Cache Hit | Data previously set in cache | `get` is called with same key | Return cached data immediately |
| MCP-CACHE-02 | Cache Miss | Key does not exist | `get` is called | Return None |
| MCP-CACHE-03 | TTL Expiration | Data set with 1s TTL | `get` is called after 2s | Return None (expired) |
| MCP-CACHE-04 | Priority Eviction | Cache full | New High Priority item inserted | Low priority item is evicted to make space |

## Batch Operations (`utils/batch_operations.py`)

### `BatchOperationManager.execute_batch`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MCP-BATCH-01 | Grouping | 10 requests for same resource type | `execute_batch` called | Requests are grouped into single optimized API call |
| MCP-BATCH-02 | Parallel Execution | 10 independent requests | `execute_batch` called | Requests are executed in parallel (async) |
| MCP-BATCH-03 | Partial Failure | 1 request fails, 9 succeed | `execute_batch` called | Returns results for 9, error info for 1 (does not crash entire batch) |

## Summarization (`utils/summarizer.py`)

### `ResponseSummarizer.summarize_findings`
| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| MCP-SUM-01 | Critical Findings | List with 5 CRITICAL findings | `summarize_findings` called | Summary prioritizes these 5, highlights "Immediate Action Required" |
| MCP-SUM-02 | Zero Findings | Empty finding list | `summarize_findings` called | Summary states "No issues found", compliance 100% |
| MCP-SUM-03 | Context Aware | Context="Executive" | `summarize_findings` called | Returns high-level stats, minimal technical jargon |

## Benefits of Complete Coverage
1.  **AI Reliability**: MCP tools are used by LLMs. If they fail or return "garbage", the AI hallucinates. High coverage ensures deterministic tool outputs (`MCP-SRV-01`).
2.  **Performance**: Testing caching and batching (`MCP-CACHE-04`, `MCP-BATCH-01`) is crucial for reducing latency and API costs when dealing with thousands of AWS resources.
3.  **Context Precision**: Verification of summarization logic (`MCP-SUM-03`) ensures that an Executive gets a different (and correct) answer than a DevOps engineer, which is a key value prop of the product.
