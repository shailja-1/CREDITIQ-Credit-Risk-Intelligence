
# CREDITIQ — Executive Business Report

## Credit Risk Intelligence & Portfolio Resilience Analysis

**Prepared by:** Shailja S  
**Industry:** Banking, Lending and Financial Services  
**Analysis Period:** 2007–2018  
**Geographic Coverage:** United States  

---

## 1. Executive Summary

CREDITIQ is an end-to-end credit risk analytics initiative designed to evaluate historical lending performance, identify portfolio vulnerabilities, estimate borrower charge-off probabilities, and assess financial resilience under simulated economic conditions.

The analysis covers 2.26 million historical accepted loans, representing approximately $34 billion in funded capital.

The findings reveal significant differences in credit performance across loan grades, substantial expected loss concentration within moderate-risk borrowers, and increased portfolio vulnerability under adverse economic scenarios.

The project combines descriptive, diagnostic, predictive and scenario-based analytics to demonstrate how data-driven intelligence can support financial risk management.

---

## 2. Portfolio Performance Overview

| Key Performance Indicator | Value |
|---|---:|
| Total Loans | 2,260,668 |
| Total Funded Capital | $34.00 Billion |
| Average Loan Amount | $15,041.66 |
| Historical Interest Received | $5.50 Billion |
| Outstanding Principal at Snapshot | $9.51 Billion |
| Resolved Loans | 1,345,310 |
| Charged-off Loans | 268,559 |
| Resolved Charge-off Rate | 19.96% |

### Management Interpretation

Approximately one in five resolved loans was charged off, demonstrating the importance of effective credit risk monitoring.

Historical lending volumes expanded substantially during the analyzed period, increasing the importance of portfolio-level exposure management.

Interest received should not be interpreted as net profitability because funding costs, operating expenses and credit losses must also be considered.

---

## 3. Credit Risk Segmentation

### Historical Performance by Loan Grade

| Loan Grade | Charge-off Rate | Average Interest Rate |
|---|---:|---:|
| A | 6.04% | 7.08% |
| B | 13.39% | 10.68% |
| C | 22.44% | 14.14% |
| D | 30.38% | 18.14% |
| E | 38.48% | 21.83% |
| F | 45.20% | 25.45% |
| G | 49.93% | 28.07% |

### Key Findings

- Grade G exhibited approximately 8.27 times the historical charge-off rate of Grade A.
- Grades D through G recorded charge-off rates exceeding 30%.
- Higher-risk grades were associated with higher average interest rates.
- Higher interest rates alone do not establish sufficient compensation for credit losses.

### Business Implication

Portfolio managers should evaluate risk-adjusted returns rather than focusing exclusively on interest income or lending volume.

---

## 4. Geographic Risk Intelligence

Historical charge-off rates varied across US states.

Selected higher-risk geographic segments included:

| State | Historical Charge-off Rate |
|---|---:|
| Mississippi | 26.08% |
| Nebraska | 25.18% |
| Arkansas | 24.09% |
| Alabama | 23.63% |
| Oklahoma | 23.48% |

### Business Implication

Geographic concentrations should be monitored alongside borrower characteristics, portfolio size and economic conditions.

Observed geographic differences should not independently determine individual lending decisions. Further investigation is necessary to identify underlying causes and potential fairness concerns.

---

## 5. Predictive Credit Risk Intelligence

Two machine learning models were evaluated using historical resolved 36-month loans:

- Logistic Regression
- Gradient Boosting

### Validation Model Comparison

| Model | ROC-AUC | Average Precision |
|---|---:|---:|
| Logistic Regression | 0.6517 | 0.2175 |
| Gradient Boosting | 0.6542 | 0.2186 |

Logistic Regression was retained as the primary model due to its interpretability and the marginal validation improvement offered by Gradient Boosting.

### Primary Model Test Performance

| Metric | Result |
|---|---:|
| ROC-AUC | 0.6516 |
| Accuracy | 68.13% |
| Precision | 22.98% |
| Recall | 48.50% |
| F1 Score | 0.3118 |
| Average Precision | 0.2329 |
| Brier Score | 0.1226 |

### Management Interpretation

The model demonstrates modest ability to distinguish between historical charged-off and fully paid loans.

At the selected 15% classification threshold, approximately 48.50% of actual charge-offs were identified.

However, the relatively low precision indicates a substantial false-positive burden. Therefore, the model is unsuitable as a standalone lending decision engine.

---

## 6. Economic Stress Testing

Financial resilience was evaluated using a simplified expected loss framework.

Expected Loss = PD × LGD × EAD

Where:

- PD represents estimated charge-off probability.
- LGD represents assumed loss given default.
- EAD is approximated using the original loan amount.

The stress simulation covers the 2015 resolved 36-month test cohort of 283,026 loans.

### Simulated Financial Exposure

| Indicator | Value |
|---|---:|
| Simulated Portfolio Exposure | $3.62 Billion |
| Baseline Expected Loss | $198.20 Million |
| Extreme Stress Expected Loss | $825.24 Million |
| Additional Extreme Stress Loss | $627.04 Million |
| Increase Relative to Baseline | 316.36% |

### Scenario Comparison

| Scenario | PD Multiplier | Assumed LGD | Expected Loss |
|---|---:|---:|---:|
| Baseline | 1.00x | 45% | $198.20M |
| Mild Recession | 1.25x | 50% | $275.28M |
| Severe Recession | 1.75x | 60% | $462.43M |
| Extreme Stress | 2.50x | 75% | $825.24M |

![Economic Stress Testing](../07_Insights/economic_stress_testing.png)

### Management Interpretation

Under the extreme stress assumptions, simulated expected losses increased to approximately 4.16 times the baseline estimate.

This illustrates the sensitivity of portfolio losses to simultaneous deterioration in borrower credit quality and recovery assumptions.

The results support the use of scenario analysis as an exploratory portfolio risk management technique.

---

## 7. Expected Loss Concentration

| Risk Category | Number of Loans | Share of Expected Loss |
|---|---:|---:|
| Low | 104,877 | 23.1% |
| Moderate | 140,936 | 53.4% |
| High | 35,506 | 21.9% |
| Very High | 1,707 | 1.6% |

![Risk Loss Concentration](../07_Insights/risk_loss_concentration.png)

### Critical Business Insight

Moderate-risk borrowers account for approximately 53.4% of baseline simulated expected losses.

Although individual very-high-risk borrowers have greater estimated charge-off probabilities, their smaller portfolio representation limits their aggregate contribution to modeled losses.

This demonstrates why portfolio concentration must be evaluated alongside individual borrower risk.

---

## 8. Strategic Business Recommendations

### Recommendation 1 — Strengthen Portfolio Monitoring

Develop regular monitoring frameworks for loan performance, credit grade exposure, delinquency trends and charge-off rates.

### Recommendation 2 — Monitor Moderate-Risk Concentration

Prioritize investigation of moderate-risk portfolio segments because of their substantial contribution to simulated aggregate losses.

### Recommendation 3 — Evaluate Risk-Adjusted Profitability

Assess pricing strategies using expected credit losses, funding costs, recovery experience and operating expenses rather than interest rates alone.

### Recommendation 4 — Establish Scenario-Based Risk Reviews

Conduct periodic scenario analysis to understand portfolio sensitivity to deteriorating credit quality and recovery rates.

### Recommendation 5 — Improve Model Validation

Conduct additional calibration assessments, independent validation, temporal stability checks and fairness evaluations before considering operational implementation.

### Recommendation 6 — Introduce Cost-Sensitive Threshold Analysis

Evaluate classification thresholds using the financial and operational costs of false positives and false negatives.

---

## 9. Proposed Management Action Plan

| Priority | Proposed Action | Suggested Owner |
|---|---|---|
| High | Review portfolio concentration | Portfolio Risk Team |
| High | Investigate moderate-risk loss exposure | Credit Risk Analytics |
| High | Conduct independent model validation | Model Risk Management |
| Medium | Evaluate risk-adjusted pricing | Finance and Pricing Team |
| Medium | Establish recurring stress reviews | Enterprise Risk Management |
| Medium | Monitor model performance and stability | Data Analytics Team |

These actions are proposed recommendations rather than implemented organizational initiatives.

---

## 10. Interactive Decision-Support Application

CREDITIQ includes a deployed Streamlit simulator capable of:

- Accepting borrower financial and credit information.
- Estimating charge-off probabilities.
- Displaying analytical risk categories.
- Calculating simulated expected losses.
- Comparing four economic stress scenarios.

[Launch CREDITIQ Risk Simulator](https://creditiq-risk-intelligence.streamlit.app/)

The application demonstrates how analytical models can be translated into accessible, interactive business tools.

---

## 11. Limitations and Responsible Use

- The dataset contains historical accepted US loans only.
- Rejected applicants are not represented.
- Predictive modeling is restricted to resolved 36-month loans.
- The chronological split does not constitute a strict point-in-time historical backtest.
- The model has modest predictive discrimination.
- Stress multipliers and LGD values are illustrative assumptions.
- Original loan amounts are used as exposure proxies.
- Geographic associations do not establish causation.
- Fairness and regulatory compliance have not been independently validated.
- Simulated losses are not IFRS 9 compliant estimates.

The system is intended exclusively for educational and portfolio demonstration purposes.

---

## 12. Executive Conclusion

CREDITIQ demonstrates how large-scale historical lending data can be transformed into structured credit risk intelligence through database analytics, predictive modeling, scenario simulation and interactive visualization.

The analysis highlights the importance of credit risk segmentation, portfolio concentration management, model interpretability and financial resilience assessment.

The project provides an integrated analytical framework for exploring lending risks while recognizing the limitations of historical data and simplified predictive assumptions.

---

**Prepared by Shailja S**

B.Tech — Computer Science & Engineering

Data Analytics | Business Intelligence | Predictive Analytics
