
# CREDITIQ | Credit Risk Intelligence & Portfolio Decision System

An end-to-end credit risk analytics project integrating advanced SQL, machine learning, financial stress testing, business intelligence, and an interactive risk simulator.

## Live Project

- [Interactive Credit Risk Simulator](https://creditiq-risk-intelligence.streamlit.app/)
- [Executive BI Dashboard](https://datastudio.google.com/reporting/ec8efe2e-04f1-4e98-bf42-3c3a1b61f2cd)

## 1. Executive Summary

CREDITIQ is an educational credit risk intelligence system designed to analyze historical lending performance, identify credit risk patterns, estimate borrower charge-off probabilities, and simulate portfolio losses under different economic scenarios.

The project transforms over 2.26 million historical loan records into actionable analytical insights through a combination of database engineering, statistical analysis, predictive modeling, and interactive visualization.

| Portfolio Metric | Value |
|---|---:|
| Total Loans Analyzed | 2,260,668 |
| Total Funded Amount | $34.00 Billion |
| Average Loan Amount | $15,041.66 |
| Interest Received | $5.50 Billion |
| Outstanding Principal at Snapshot | $9.51 Billion |
| Resolved Loans | 1,345,310 |
| Charged-off Loans | 268,559 |
| Resolved Charge-off Rate | 19.96% |

## 2. Business Objectives

- Analyze historical lending portfolio performance.
- Identify high-risk loan grades and geographic concentrations.
- Understand borrower characteristics associated with charge-offs.
- Estimate borrower-level charge-off probabilities.
- Simulate financial losses under economic stress.
- Communicate analytical findings through executive dashboards.
- Develop an interactive predictive risk assessment application.

## 3. Technology Stack

| Technology | Application |
|---|---|
| PostgreSQL | Database management and advanced SQL analytics |
| pgAdmin 4 | Database administration |
| Python | Data preparation and predictive modeling |
| Pandas & NumPy | Data transformation and numerical analysis |
| Scikit-learn | Machine learning and model evaluation |
| Matplotlib & Seaborn | Statistical visualization |
| Google Data Studio | Business intelligence dashboards |
| Plotly | Interactive financial visualization |
| Streamlit | Web application development |
| Git & GitHub | Version control and project hosting |
| Streamlit Community Cloud | Application deployment |

## 4. Dataset Overview

Source: LendingClub historical accepted loan dataset.

- Period: 2007–2018
- Original Records: 2,260,701
- Valid Loan Records: 2,260,668
- Original Features: 151
- Analytical Columns: 46
- Invalid Loan IDs Removed: 33
- Duplicate Valid Loan IDs: 0

[Dataset Source — Kaggle](https://www.kaggle.com/datasets/wordsforthewise/lending-club)

Raw and large processed datasets are excluded from this repository.

## 5. Project Architecture

```mermaid
flowchart TD
    A[LendingClub Raw Dataset] --> B[Data Quality Audit]
    B --> C[Data Cleaning]
    C --> D[Feature Engineering]
    D --> E[PostgreSQL Database]
    E --> F[Advanced SQL Analytics]
    F --> G[Executive BI Dashboard]
    D --> H[Predictive Modeling]
    H --> I[Champion-Challenger Comparison]
    I --> J[Financial Stress Testing]
    J --> G
    I --> K[Streamlit Risk Simulator]
    J --> K
    K --> L[Cloud Deployment]
```

## 6. Data Cleaning & Feature Engineering

Data preparation included:

- Loan identifier validation
- Duplicate detection
- Missing value assessment
- Financial anomaly detection
- Data type standardization
- Date transformation
- Target variable construction
- Leakage-aware feature selection

Engineered features included:

- FICO credit score midpoint
- Loan-to-income ratio
- Installment-to-income ratio
- Credit history duration
- Funding ratio
- Loan term in months
- Historical charge-off target

The modeling target classified Fully Paid loans as 0 and Charged Off loans as 1. Other loan statuses were excluded from predictive modeling but retained for historical portfolio reporting.

## 7. Advanced SQL Analytics

PostgreSQL was used to perform:

- Executive portfolio KPI analysis
- Loan grade risk segmentation
- Monthly loan origination analysis
- Geographic portfolio concentration
- Debt-to-income risk analysis
- Historical loan vintage analysis
- Delinquency analysis
- Principal recovery and cash-flow analysis
- Dashboard-ready analytical views
- Database indexing

SQL techniques include CTEs, joins, conditional aggregation, window functions, date functions, and database views.

## 8. Predictive Modeling

Two machine learning models were developed:

1. Logistic Regression
2. Gradient Boosting

The modeling population consisted of resolved 36-month accepted loans.

### Chronological Data Split

| Dataset | Loan Origination Period | Records |
|---|---|---:|
| Training | 2011–2013 | 157,993 |
| Validation | 2014 | 162,570 |
| Test | 2015 | 283,026 |
| Total | 2011–2015 | 603,589 |

Preprocessing included median imputation, categorical imputation, standardization, and one-hot encoding within a machine learning pipeline.

### Champion-Challenger Comparison

| Model | Validation ROC-AUC | Average Precision | Brier Score |
|---|---:|---:|---:|
| Logistic Regression | 0.6517 | 0.2175 | 0.1145 |
| Gradient Boosting | 0.6542 | 0.2186 | 0.1143 |

Logistic Regression was retained as the primary model because of its interpretability and the marginal validation performance improvement offered by Gradient Boosting.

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

A classification threshold of 0.15 was selected by maximizing the F1 score across evaluated validation thresholds.

The model demonstrates modest predictive discrimination and is intended for educational risk analysis rather than production underwriting.

## 9. Financial Stress Testing

Expected loss was estimated using the simplified framework:

**Expected Loss = PD × LGD × EAD**

Where:

- PD: Estimated charge-off probability
- LGD: Assumed Loss Given Default
- EAD: Original loan amount used as an exposure proxy

### Economic Scenario Analysis

| Scenario | PD Multiplier | LGD | Simulated Expected Loss |
|---|---:|---:|---:|
| Baseline | 1.00x | 45% | $198.20M |
| Mild Recession | 1.25x | 50% | $275.28M |
| Severe Recession | 1.75x | 60% | $462.43M |
| Extreme Stress | 2.50x | 75% | $825.24M |

Simulated Portfolio Exposure: $3.62 Billion

Additional Loss Under Extreme Stress: $627.04 Million

Increase in Expected Loss: 316.36%

![Economic Stress Testing](07_Insights/economic_stress_testing.png)

### Expected Loss Concentration

Moderate-risk borrowers accounted for approximately 53.4% of baseline simulated losses, highlighting the importance of portfolio concentration alongside individual borrower risk.

![Risk Loss Concentration](07_Insights/risk_loss_concentration.png)

## 10. Executive Business Intelligence Dashboard

The dashboard contains four analytical pages:

### Page 1 — Executive Portfolio Overview

Portfolio KPIs, monthly lending trends, loan grade distribution, and geographic exposure.
![Executive Portfolio Overview](05_Dashboard/Screenshots/01_executive_overview.png)

### Page 2 — Credit Risk Intelligence

Historical charge-off rates, interest rate analysis, geographic risk, and conditional-formatting risk matrix.
![Credit Risk Intelligence](05_Dashboard/Screenshots/02_credit_risk.png)
### Page 3 — Predictive Model Performance

Model evaluation metrics, champion-challenger comparison, coefficient analysis, and threshold optimization.
![Predictive Model Performance](05_Dashboard/Screenshots/03_model_performance.png)
### Page 4 — Economic Stress Testing

Expected loss KPIs, economic scenario comparison, risk concentration, and scenario risk matrix.
![Economic Stress Testing](05_Dashboard/Screenshots/04_stress_testing.png)
## 11. Key Business Findings

- Historical charge-off rates increased from 6.04% for Grade A loans to 49.93% for Grade G loans.
- Approximately 19.96% of resolved loans were charged off.
- Moderate-risk borrowers contributed approximately 53.4% of baseline simulated expected losses.
- Extreme stress assumptions increased simulated losses to approximately 4.16 times the baseline estimate.
- Gradient Boosting provided only a marginal validation improvement over Logistic Regression.

## 12. Business Recommendations

- Monitor portfolio concentration across borrower risk segments.
- Investigate the relationship between risk-based pricing and historical charge-offs.
- Evaluate portfolio resilience under multiple economic scenarios.
- Monitor model calibration and predictive performance over time.
- Consider classification thresholds alongside business costs and operational constraints.
- Conduct independent validation and fairness assessments before any real-world implementation.

## 13. Interactive Credit Risk Simulator

The deployed Streamlit application allows users to:

- Enter borrower financial information.
- Modify credit profile characteristics.
- Generate estimated charge-off probabilities.
- View analytical risk classifications.
- Adjust assumed LGD.
- Calculate simulated expected losses.
- Compare four economic stress scenarios.
- Visualize scenario-level financial losses.

### Functional Application Testing

| Test Profile | Estimated PD | Risk Category | Expected Loss |
|---|---:|---|---:|
| Profile A | 2.26% | Low | $101.88 |
| Profile B | 3.72% | Low | $251.41 |
| Profile C | 73.73% | Very High | $9,953.74 |

These are illustrative application tests, not independent measures of predictive accuracy.

[Launch Live Simulator](https://creditiq-risk-intelligence.streamlit.app/)

## 14. Repository Structure

```text
CREDITIQ-Credit-Risk-Intelligence/
├── .streamlit/
├── 02_SQL/
├── 03_Python/
├── 05_Dashboard/
├── 06_Risk_Simulator/
├── 07_Insights/
├── 08_Documentation/
├── 10_Trained_Model/
├── .gitignore
├── requirements.txt
└── README.md
```

## 15. Run the Application Locally

Clone the repository:

```bash
git clone https://github.com/shailja-1/CREDITIQ-Credit-Risk-Intelligence.git
cd CREDITIQ-Credit-Risk-Intelligence
```

Create and activate a Python 3.12 virtual environment:

```bash
python3.12 -m venv .venv
source .venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Launch the application:

```bash
streamlit run 06_Risk_Simulator/app.py
```

The application uses the saved primary model. Reproducing the complete analytical pipeline additionally requires downloading the original dataset and configuring PostgreSQL.

## 16. Model Limitations & Responsible Use

- The dataset represents historical accepted US loans.
- Rejected loan applications are not represented.
- Predictive modeling is restricted to resolved 36-month loans.
- Historical relationships may not generalize to current lending populations.
- The chronological split is not a strict point-in-time historical backtest.
- The test results were previously inspected during project development.
- Risk categories are project-defined analytical bands.
- Stress scenario multipliers and LGD assumptions are illustrative.
- Original loan amounts are exposure proxies rather than actual exposure at default.
- Model fairness and regulatory compliance have not been independently validated.
- Results are not IFRS 9 compliant expected credit loss estimates.

This project is intended solely for educational and portfolio demonstration purposes. It must not be used for actual lending or credit approval decisions.

## 17. Author

**Shailja S**

B.Tech — Computer Science & Engineering

Data Analytics | SQL | Business Intelligence | Predictive Analytics

[GitHub Profile](https://github.com/shailja-1)
