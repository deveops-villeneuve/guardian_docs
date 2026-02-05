---
codex: Guardian Agent Enterprise
volume: "Vol_06_Testing_Arsenal"
volume_title: "Arsenal de Testes"
chapter_id: "Ch_780f73_ATDD"
original_path: "tests/unit/src/guardian_agent/ai_agent/models/ATDD.md"
migration_date: "2026-01-31"
---

# Atdd

> *From 🧪 Arsenal de Testes | Source: `tests/unit/src/guardian_agent/ai_agent/models/ATDD.md`*

---

# ATDD Specifications for AI Agent Models

This document defines the Acceptance Test-Driven Development (ATDD) scenarios for the `models` module unit tests. Each scenario corresponds to a unit test and is linked via the `@pytest.mark.atdd("ID")` marker.

## 1. Predictive Compliance (`test_predictive_compliance.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| PRED-001 | Risk Factor Creation | Risk factor parameters provided | RiskFactor is initialized | Should store all values correctly |
| PRED-002 | Risk Factor Defaults | No parameters provided | RiskFactor is initialized | Should have default empty/zero values |
| PRED-003 | Forecast Creation | All forecast parameters provided | ComplianceForecast is initialized | Should store all values correctly |
| PRED-004 | Forecast Timestamp | No timestamp provided | ComplianceForecast is initialized | Should set current timestamp automatically |
| PRED-005 | Forecast Lists Init | No lists provided | ComplianceForecast is initialized | Should initialize empty lists for factors/recommendations |
| PRED-006 | Feature Importances | Model with feature_importances_ | analyze is called | Should return list of (feature, score) tuples |
| PRED-007 | No Feature Importances | Model without feature_importances_ | analyze is called | Should return empty list |
| PRED-008 | Analyzer Exception | Model raises exception on access | analyze is called | Should return empty list gracefully |
| PRED-009 | Model Init | No parameters | PredictiveCompliance initialized | Should create model with correct version |
| PRED-010 | XGBoost Init | XGBoost available | PredictiveCompliance initialized | Should create XGBoost components |
| PRED-011 | Predict Risk | Account ID and timeframe | predict_compliance_risk called | Should return valid ComplianceForecast |
| PRED-012 | Confidence Timeframe | Various timeframes (7, 30, 90) | _calculate_forecast_confidence called | Should decrease confidence as timeframe increases |
| PRED-013 | Confidence 1 Day | 1 day timeframe | _calculate_forecast_confidence called | Should return high confidence (0.9) |
| PRED-014 | Confidence Long Term | 365 days timeframe | _calculate_forecast_confidence called | Should return baseline confidence (0.5) |
| PRED-015 | Factor Description | Known feature name | _get_factor_description called | Should return specific description |
| PRED-016 | Unknown Factor Desc | Unknown feature name | _get_factor_description called | Should return default description |
| PRED-017 | Mitigation Strategy | Known feature name | _get_mitigation_strategy called | Should return specific strategy |
| PRED-018 | Unknown Mitigation | Unknown feature name | _get_mitigation_strategy called | Should return default strategy |
| PRED-019 | Fallback Prediction | Account ID and timeframe | _fallback_compliance_prediction called | Should return forecast with low confidence (0.3) |
| PRED-020 | Baseline Calc | Account ID and timeframe | _calculate_baseline_compliance_forecast called | Should return score between 0-100 |
| PRED-021 | Baseline Short Term | Short timeframe (<=7d) | _calculate_baseline_compliance_forecast called | Should apply positive adjustment (+5) |
| PRED-022 | Baseline Long Term | Long timeframe (>30d) | _calculate_baseline_compliance_forecast called | Should apply negative adjustment (-10) |
| PRED-023 | Extract Feat Empty | Empty history | _extract_predictive_features called | Should return default feature array |
| PRED-024 | Extract Feat Data | Valid history | _extract_predictive_features called | Should calculate statistical features (mean, std, etc) |
| PRED-025 | Predict Untrained | Model not trained | _predict_with_xgboost called | Should return neutral score (50.0) |
| PRED-026 | Analyze Risk Untrained | Model not trained | _analyze_risk_factors called | Should return generic "historical trend" factor |
| PRED-027 | Recs Low Score | Low predicted score | _generate_preventive_recommendations called | Should return urgent/immediate action items |
| PRED-028 | Recs High Score | High predicted score | _generate_preventive_recommendations called | Should return "maintain stable" items |
| PRED-029 | Conf History Data | Historical scores exist | _calculate_confidence called | Should return weighted confidence |
| PRED-030 | Conf No History | No historical scores | _calculate_confidence called | Should return base confidence (0.6) |
| PRED-031 | Get History | Account ID | get_compliance_history called | Should return list of history items |
| PRED-032 | Train No Data | Empty training data | train_model called | Should return False |
| PRED-033 | Train With Data | Valid training data | train_model called | Should return True and set is_trained |
| PRED-034 | Model Info | Initialized model | get_model_info called | Should return detailed dictionary |

## 2. Anomaly Detector (`test_anomaly_detector.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| ANOM-001 | Result Defaults | No parameters | AnomalyResult initialized | Should have default values (score=0, severity=LOW) |
| ANOM-002 | Result Custom | Custom parameters | AnomalyResult initialized | Should store provided values |
| ANOM-003 | Detector Init DB | DB Manager provided | AnomalyDetector initialized | Should store dependency and init forest |
| ANOM-004 | Detector Init Forest | Valid args | AnomalyDetector initialized | Should create IsolationForest instance |
| ANOM-005 | Severity Low | Score 0.2 | _determine_severity called | Should return "LOW" |
| ANOM-006 | Severity Medium | Score 0.5 | _determine_severity called | Should return "MEDIUM" |
| ANOM-007 | Severity High | Score 0.75 | _determine_severity called | Should return "HIGH" |
| ANOM-008 | Severity Critical | Score 0.95 | _determine_severity called | Should return "CRITICAL" |
| ANOM-009 | Baseline Score | Empty data | _calculate_baseline_anomaly_score called | Should return fallback score |
| ANOM-010 | Feature Extraction | Resource dict | _extract_resource_features called | Should return valid numpy array |
| ANOM-011 | Generate Recs | High anomaly score | _generate_recommendations called | Should return list of recommendations |
| ANOM-012 | Model Info | Initialized detector | get_model_info called | Should return info dict |
| ANOM-013 | Configuration Drift | Resource data | detect_configuration_drift called | Should return AnomalyResult object |

## 3. AI Enhanced Calculator (`test_ai_enhanced_compliance_calculator.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| CALC-001 | Result All Params | All fields provided | EnhancedComplianceResult init | Should store all fields (score, insights, etc) |
| CALC-002 | Result Defaults | Minimal fields | EnhancedComplianceResult init | Should use defaults for optional fields |
| CALC-003 | Result Timestamp | Custom timestamp | EnhancedComplianceResult init | Should preserve specific timestamp |
| CALC-004 | Init Rules | Rules list and DB | Calculator initialized | Should store rules and db reference |
| CALC-005 | Init No DB | Only rules list | Calculator initialized | Should handle missing DB gracefully |
| CALC-006 | Set Account | Account ID string | set_account_id called | Should update internal state |
| CALC-007 | Info Dict | Initialized calc | get_calculator_info called | Should return dict with type info |
| CALC-008 | Version Info | Initialized calc | get_calculator_info called | Should include version string |
| CALC-009 | Conf Valid | Valid insights dict | _calculate_avg_ai_confidence called | Should calculate average correctly |
| CALC-010 | Conf Empty | Empty insights | _calculate_avg_ai_confidence called | Should return default (0.5) |
| CALC-011 | Calc AI | Resource data | calculate_with_ai called | Should return EnhancedComplianceResult |
| CALC-012 | Calc AI No ID | Resource without ID | calculate_with_ai called | Should succeed with generated/null ID |
| CALC-013 | Combine No AI | No AI insights | _combine_traditional_and_ai_scores called | Should return original score |
| CALC-014 | Combine Anomaly | High anomaly score | _combine_traditional_and_ai_scores called | Should reduce final score |
| CALC-015 | Combine Risk | Risk predictions | _combine_traditional_and_ai_scores called | Should adjust based on risk |
| CALC-016 | Enrich Issues | Recs in insights | _enrich_issues_with_ai_insights called | Should append recommendations to issues |
| CALC-017 | Enrich Issues Empty | Empty insights | _enrich_issues_with_ai_insights called | Should return original issues list |
| CALC-018 | Enrich Details | AI metadata | _enrich_details_with_ai_insights called | Should merge AI details into original dict |
| CALC-019 | Enrich Details Empty | Empty metadata | _enrich_details_with_ai_insights called | Should return original dict |
| CALC-020 | PreCalc No DB | Missing DB | _get_pre_calculated_ai_insights called | Should return None |
| CALC-021 | PreCalc No Acct | Missing Account ID | _get_pre_calculated_ai_insights called | Should return None |

## 4. Advanced Correlation (`test_advanced_correlation.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| ADVC-001 | Attack Types | Enum definition | accessing values | Should match constant strings |
| ADVC-002 | Result Default | No parameters | ComplexCorrelationResult init | Should have UNKNOWN type and 0 confidence |
| ADVC-003 | Result Custom | Specific type/conf | ComplexCorrelationResult init | Should store values correctly |
| ADVC-004 | Graph Builder Init | No parameters | AWSResourceGraphBuilder init | Should start with None graph |
| ADVC-005 | Build From Empty | Empty list | build_from_findings called | Should succeed with empty result |
| ADVC-006 | Build Nodes | Valid findings | build_from_findings called | Should create graph nodes |
| ADVC-007 | Connect Same Svc | 2 findings same svc | _should_connect_findings called | Should return True |
| ADVC-008 | Connect Diff Svc | 2 findings diff svc | _should_connect_findings called | Should return False/Logic |
| ADVC-009 | Edge Weight | 2 valid findings | _calculate_edge_weight called | Should calculate normalized weight |
| ADVC-010 | Pattern Init | No parameters | AttackPatternDetector init | Should load known patterns |
| ADVC-011 | Temporal Empty | Empty list | analyze_temporal_patterns called | Should return empty dict |
| ADVC-012 | Temporal Valid | Findings with times | analyze_temporal_patterns called | Should return pattern matches |
| ADVC-013 | Detect Keyword | Findings with text | _detect_pattern_in_findings called | Should return match score |
| ADVC-014 | GNN Forward | Random tensor | AWSGNN.forward called | Should produce output tensor |
| ADVC-015 | Engine Init | No parameters | AdvancedCorrelationEngine init | Should init GNN, Builder, Detector |
| ADVC-016 | Detect Complex | Findings list | detect_complex_attack_patterns called | Should return ComplexCorrelationResult |
| ADVC-017 | Classify Type | Prob vector | _classify_attack_type called | Should return AttackType enum |
| ADVC-018 | Identify Affected | Graph and findings | _identify_affected_resources called | Should return resource list |
| ADVC-019 | Build Timeline | Timestamped findings | _build_detailed_timeline called | Should sort chronologically |
| ADVC-020 | Remediation | Type and patterns | _generate_remediation_strategy called | Should return strategy dict |
| ADVC-021 | Fallback | Engine error/empty | _fallback_correlation_analysis called | Should return safe fallback result |

## 5. Intelligent Correlator (`test_intelligent_correlator.py`)

| ID | Scenario | Given | When | Then |
|----|----------|-------|------|------|
| INTC-001 | Finding Default | No args | Finding initialized | Should have defaults |
| INTC-002 | Finding Custom | Setup args | Finding initialized | Should store values |
| INTC-003 | Result Default | No args | CorrelationResult initialized | Should have defaults |
| INTC-004 | Result Custom | Setup args | CorrelationResult initialized | Should store values |
| INTC-005 | Analyzer Empty | Empty list | TemporalAnalyzer.analyze | Should return safe dict |
| INTC-006 | Analyzer Single | One finding | TemporalAnalyzer.analyze | Should succeed |
| INTC-007 | Analyzer Burst | Close timestamps | TemporalAnalyzer.analyze | Should detect burst pattern |
| INTC-008 | Correlator Init | No args | IntelligentCorrelator init | Should init sub-components |
| INTC-009 | Correlate Empty | Empty list | correlate_security_events | Should return 0 probability |
| INTC-010 | Correlate Single | One finding | correlate_security_events | Should return basic correlation |
| INTC-011 | Correlate Multi | Multiple services | correlate_security_events | Should detect cross-service links |
| INTC-012 | High Severity | Critical findings | correlate_security_events | Should increase probability |
| INTC-013 | Build Graph | Findings list | _build_service_graph | Should return node structure |
| INTC-014 | Detect Seq | Timed findings | _detect_attack_sequences | Should identify sequence list |
| INTC-015 | Calc Prob | Graph/Patterns | _calculate_attack_probability | Should return 0.0-1.0 |
| INTC-016 | Identify Svcs | Graph/Findings | _identify_correlated_services | Should return unique services |
| INTC-017 | Build Timeline | Findings list | _build_attack_timeline | Should sort by time |
| INTC-018 | Priority High | Prob > 0.8 | _determine_priority | Should be HIGH/CRITICAL |
| INTC-019 | Priority Med | Prob 0.5 | _determine_priority | Should be MEDIUM |
| INTC-020 | Priority Low | Prob 0.1 | _determine_priority | Should be LOW |
| INTC-021 | Classify Unk | No strong pattern | _classify_attack_type | Should return UNKNOWN |
| INTC-022 | Classify Pattern | Strong pattern | _classify_attack_type | Should return specific type |
| INTC-023 | Calc Conf | All inputs | _calculate_correlation_confidence | Should return confidence score |
| INTC-024 | Train Bool | Valid data | train_model | Should return bool result |
| INTC-025 | Train Empty | Empty data | train_model | Should handled gracefully |
| INTC-026 | Info Dict | Initialized | get_model_info | Should return dict |
| INTC-027 | Info Fields | Initialized | get_model_info | Should have version/type |
