
# CREDITIQ — Technical Methodology

**Author:** Shailja S  
**Domain:** Credit Risk Analytics & Financial Intelligence  
**Project Type:** End-to-End Data Analytics and Predictive Modeling

---

## 1. Technical Architecture

CREDITIQ integrates six major analytical layers:

1. Data extraction and validation
2. Data cleaning and feature engineering
3. PostgreSQL database and SQL analytics
4. Machine learning and model evaluation
5. Business intelligence and financial stress testing
6. Interactive application and cloud deployment

The architecture separates raw data, processed data, analytical outputs, trained models, visualization assets and documentation.

---

## 2. Data Source and Processing

### Dataset

LendingClub historical accepted loans dataset covering 2007–2018.

Source:
https://www.kaggle.com/datasets/wordsforthewise/lending-club

| Data Attribute | Value |
|---|---:|
| Original Records | 2,260,701 |
| Original Columns | 151 |
| Extracted Columns | 33 |
| Invalid Loan IDs | 33 |
| Valid Loan Records | 2,260,668 |
| Duplicate Valid Loan IDs | 0 |
| Final Analytical Columns | 46 |

### Memory-Efficient Processing

The original compressed dataset was processed using pandas chunk-based extraction.

Chunk size: 50,000 records.

This reduced memory requirements and avoided loading the entire original dataset into memory simultaneously.

---

## 3. Data Quality Management

The data quality framework included:

- Primary identifier validation
- Duplicate loan detection
- Missing value assessment
- Financial anomaly detection
- Data type validation
- Date consistency checks
- Target variable validation
- Infinite value detection

### Data Cleaning Decisions

| Data Quality Issue | Treatment |
|---|---|
| Invalid Loan IDs | Quarantined and excluded |
| Duplicate IDs | Validated for uniqueness |
| Missing Employment Length | Assigned Unknown category |
| Zero Annual Income | Retained and flagged |
| Negative DTI | Converted to missing and flagged |
| Missing Numerical Values | Imputed within the training pipeline |
| Unresolved Loan Statuses | Excluded from predictive modeling |

Detailed cleaning decisions are recorded in:

[data_cleaning_decision_log.csv](data_cleaning_decision_log.csv)

---

## 4. PostgreSQL Database Architecture

Database: creditiq_db

Schema: creditiq

Primary Table: creditiq.loans

The database contains the validated analytical loan records, with loan ID serving as the primary identifier.

### SQL Implementation

- Explicit database schema
- Primary key constraints
- Bulk CSV data loading
- Database indexing
- Common table expressions
- Window functions
- Conditional aggregation
- Date-based portfolio analysis
- Analytical views

### Dashboard Views

| Database View | Purpose |
|---|---|
| vw_executive_kpis | Executive portfolio indicators |
| vw_grade_risk | Loan grade risk analysis |
| vw_monthly_portfolio | Monthly lending trends |
| vw_geographic_risk | State-level portfolio analysis |

Indexes were introduced to support analytical queries. Quantified query performance improvements were not independently benchmarked.

[SQL Scripts](../02_SQL/)

---

## 5. Feature Engineering

| Engineered Feature | Calculation |
|---|---|
| FICO Score | Mean of lower and upper FICO ranges |
| Loan-to-Income Ratio | Loan amount / Annual income × 100 |
| Installment-to-Income Ratio | Monthly installment / Monthly income × 100 |
| Credit History | Months between earliest credit date and loan issue date |
| Funding Ratio | Funded amount / Loan amount × 100 |
| Loan Term | Numerical extraction from original term field |
| Default Target | Binary charge-off outcome |

Division-by-zero conditions and invalid financial values were handled during feature construction.

---

## 6. Target Variable Definition

The binary classification target was constructed as follows:

| Loan Status | Target |
|---|---:|
| Fully Paid | 0 |
| Charged Off | 1 |
| Other Statuses | Excluded from modeling |

### Target Distribution Across Historical Data

| Category | Records |
|---|---:|
| Fully Paid | 1,076,751 |
| Charged Off | 268,559 |
| Other or Unresolved Statuses | 915,358 |

The historical charge-off rate among resolved loans was approximately 19.96%.

This historical rate should not be interpreted as a forward-looking probability of default.

---

## 7. Model Feature Selection

The predictive model uses 18 input features.

### Numerical Features

| Feature |
|---|
| loan_amnt |
| annual_inc |
| dti |
| fico_score |
| term_months |
| delinq_2yrs |
| inq_last_6mths |
| open_acc |
| pub_rec |
| revol_util |
| total_acc |
| loan_to_income_pct |
| credit_history_months |

### Categorical Features

| Feature |
|---|
| emp_length |
| home_ownership |
| verification_status |
| purpose |
| application_type |

The model excludes post-origination payment and recovery information.

Loan grade and interest rate were intentionally excluded to reduce dependence on the lender's existing risk assessment and pricing decisions.

The term feature is fixed at 36 months within the modeled population.

---

## 8. Modeling Population and Chronological Split

Predictive modeling was restricted to resolved 36-month loans originated between 2011 and 2015.

This restriction reduces the influence of incomplete loan outcome histories in more recent origination cohorts.

| Dataset | Origination Years | Records |
|---|---|---:|
| Training | 2011–2013 | 157,993 |
| Validation | 2014 | 162,570 |
| Testing | 2015 | 283,026 |
| Total | 2011–2015 | 603,589 |

A chronological split was selected instead of random splitting to assess generalization across origination periods.

However, the split is not a strict point-in-time backtest because historical outcome availability at each decision date was not reconstructed.

---

## 9. Preprocessing Pipeline

The Scikit-learn preprocessing pipeline applies separate transformations to numerical and categorical variables.

### Numerical Processing

- Median imputation
- Standard scaling

### Categorical Processing

- Missing category imputation
- One-hot encoding
- Unknown category handling

The preprocessing transformations were fitted using training data and subsequently applied to validation and test datasets.

This reduces preprocessing-related information leakage.

---

## 10. Model Development

### Primary Model — Logistic Regression

Logistic Regression estimates a binary outcome probability using the logistic transformation of a weighted combination of input features.

P(Y = 1 | X) = 1 / (1 + exp(-z))

Where z represents the linear combination of model features and coefficients.

### Challenger Model — Gradient Boosting

Gradient Boosting was evaluated as a nonlinear alternative capable of capturing more complex relationships between borrower characteristics.

### Champion-Challenger Results

| Model | Validation ROC-AUC | Average Precision |
|---|---:|---:|
| Logistic Regression | 0.6517 | 0.2175 |
| Gradient Boosting | 0.6542 | 0.2186 |

Logistic Regression was retained because of its interpretability and the marginal validation performance improvement offered by Gradient Boosting.

---

## 11. Classification Threshold Optimization

Instead of relying on the conventional 0.50 classification threshold, multiple thresholds were evaluated using validation data.

Threshold range: 0.10 to 0.60.

Selected threshold: 0.15.

Selection criterion: Maximum F1 score among evaluated thresholds.

The classification rule is:

- Probability >= 0.15: Above analytical risk threshold
- Probability < 0.15: Below analytical risk threshold

This threshold is an experimental classification rule rather than a lending approval policy.

---

## 12. Model Evaluation

### Primary Model Test Results

| Evaluation Metric | Value |
|---|---:|
| Accuracy | 0.6813 |
| Precision | 0.2298 |
| Recall | 0.4850 |
| F1 Score | 0.3118 |
| ROC-AUC | 0.6516 |
| Average Precision | 0.2329 |
| Brier Score | 0.1226 |

### Evaluation Framework

- Confusion matrix
- Classification metrics
- ROC curve analysis
- Probability calibration assessment
- Threshold sensitivity analysis
- Champion-challenger comparison
- Logistic Regression coefficient analysis

The model demonstrates modest predictive discrimination.

The test dataset was inspected during project development and should not be described as a completely untouched final holdout.

[Model Performance Results](../07_Insights/model_test_performance.csv)

---

## 13. Analytical Risk Categories

| Category | Estimated Charge-off Probability |
|---|---|
| Low | 0% to 10% |
| Moderate | Above 10% to 20% |
| High | Above 20% to 35% |
| Very High | Above 35% to 100% |

These categories are project-defined analytical bands.

They are separate from the binary classification threshold of 15% and are not official banking risk classifications.

---

## 14. Financial Stress Testing Methodology

Expected Loss = PD × LGD × EAD

Where:

- PD is the estimated charge-off probability.
- LGD is an assumed loss severity.
- EAD is approximated using the original loan amount.

### Portfolio Scenario Parameters

| Scenario | PD Multiplier | LGD |
|---|---:|---:|
| Baseline | 1.00 | 45% |
| Mild Recession | 1.25 | 50% |
| Severe Recession | 1.75 | 60% |
| Extreme Stress | 2.50 | 75% |

Stressed PD = Minimum of (Baseline PD × Multiplier) and 1.

Portfolio expected loss is calculated by aggregating borrower-level simulated expected losses.

### Portfolio Results

| Scenario | Expected Loss |
|---|---:|
| Baseline | $198.20M |
| Mild Recession | $275.28M |
| Severe Recession | $462.43M |
| Extreme Stress | $825.24M |

The simulator additionally allows users to adjust baseline LGD while ensuring that stressed scenario LGDs do not fall below the selected baseline.

The scenario assumptions are illustrative and are not calibrated macroeconomic forecasts.

---

## 15. Business Intelligence Architecture

Google Data Studio was used to develop four analytical dashboard pages.

1. Executive Portfolio Overview
2. Credit Risk Intelligence
3. Predictive Model Performance
4. Economic Stress Testing

Aggregated datasets generated through SQL and Python support dashboard visualization.

The dashboard uses a consistent navy-blue and teal visual identity.

[Dashboard Resources](../05_Dashboard/)

---

## 16. Application Architecture

The Streamlit application loads the serialized primary model and its associated feature definitions and classification threshold.

Application workflow:

1. Accept borrower input values.
2. Validate financial and credit information.
3. Construct the required model features.
4. Apply the fitted preprocessing pipeline.
5. Generate estimated charge-off probability.
6. Assign an analytical risk category.
7. Calculate simulated expected loss.
8. Generate economic stress scenarios.
9. Display results through interactive visualizations.

The application uses the saved model without requiring a live PostgreSQL connection.

---

## 17. Functional Application Testing

| Test | Result |
|---|---|
| Strong Borrower Profile | 2.26% estimated PD |
| Intermediate Borrower Profile | 3.72% estimated PD |
| Weak Borrower Profile | 73.73% estimated PD |
| Zero LGD Test | Baseline expected loss validation |
| Invalid Account Count | Input validation check |
| Stressed PD Upper Bound | Probability capped at 100% |
| Cloud Deployment | Application launched successfully |

These functional tests demonstrate application behavior, not statistical model accuracy.

---

## 18. Deployment and Version Control

| Component | Technology |
|---|---|
| Application Framework | Streamlit |
| Model Serialization | Joblib |
| Visualization | Plotly |
| Python Environment | Python 3.12 |
| Version Control | Git |
| Repository Hosting | GitHub |
| Cloud Hosting | Streamlit Community Cloud |

Dependency versions are recorded in requirements.txt.

Raw datasets, large processed datasets, virtual environments and credential files are excluded from the public repository.

Live application:
https://creditiq-risk-intelligence.streamlit.app/

Repository:
https://github.com/shailja-1/CREDITIQ-Credit-Risk-Intelligence

---

## 19. Reproducibility

The repository contains:

- SQL database and analysis scripts
- Data preparation notebook
- Predictive modeling notebook
- Aggregated dashboard datasets
- Model evaluation outputs
- Stress testing results
- Serialized trained models
- Streamlit application source code
- Dependency configuration
- Technical and business documentation

Complete pipeline reproduction requires obtaining the original dataset, configuring PostgreSQL and installing the additional notebook and database dependencies.

Independent clean-environment reproduction has not yet been verified.

---

## 20. Limitations and Future Improvements

### Current Limitations

- Accepted-loan selection bias
- Historical US lending data
- Restricted 36-month modeling population
- Modest predictive discrimination
- Limited precision at the selected threshold
- Potential temporal distribution shift
- Simplified exposure and recovery assumptions
- No independent fairness or regulatory assessment
- No strict point-in-time historical backtesting

### Proposed Future Improvements

- Independent out-of-time model validation
- Probability recalibration
- Cost-sensitive threshold optimization
- Hyperparameter optimization
- Model explainability using SHAP
- Borrower segment stability monitoring
- Macroeconomic scenario calibration
- Automated data pipelines
- Model drift monitoring
- Fairness and bias assessment

These improvements are proposed extensions and are not claimed as implemented features.

---

## 21. Responsible Use

CREDITIQ is an educational data analytics and machine learning portfolio project.

It is not a production underwriting system, a regulatory credit risk model or an IFRS 9 compliant expected credit loss engine.

The application must not be used to determine actual loan approvals, pricing or lending eligibility.

---

**Developed by Shailja S**

B.Tech — Computer Science & Engineering

Data Analytics | SQL | Business Intelligence | Predictive Analytics
