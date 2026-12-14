CREATE TABLE creditiq.loans (

    -- Loan identification
    id VARCHAR(30) PRIMARY KEY,

    -- Loan financial information
    loan_amnt NUMERIC,
    funded_amnt NUMERIC,
    term TEXT,
    int_rate NUMERIC,
    installment NUMERIC,

    -- Borrower risk profile
    grade VARCHAR(5),
    sub_grade VARCHAR(5),
    emp_length TEXT,
    home_ownership TEXT,
    annual_inc NUMERIC,
    verification_status TEXT,

    -- Loan information
    issue_d TEXT,
    loan_status TEXT,
    purpose TEXT,
    addr_state VARCHAR(5),

    -- Credit history and debt profile
    dti NUMERIC,
    delinq_2yrs NUMERIC,
    earliest_cr_line TEXT,
    fico_range_low NUMERIC,
    fico_range_high NUMERIC,
    inq_last_6mths NUMERIC,
    open_acc NUMERIC,
    pub_rec NUMERIC,
    revol_bal NUMERIC,
    revol_util NUMERIC,
    total_acc NUMERIC,
    application_type TEXT,

    -- Historical repayment performance
    total_pymnt NUMERIC,
    total_rec_prncp NUMERIC,
    total_rec_int NUMERIC,
    recoveries NUMERIC,
    out_prncp NUMERIC,

    -- Data quality flags
    zero_income_flag SMALLINT,
    negative_dti_flag SMALLINT,

    -- Standardized columns
    term_months INTEGER,
    issue_date DATE,
    earliest_credit_date DATE,

    -- Engineered financial features
    loan_to_income_pct NUMERIC,
    installment_to_income_pct NUMERIC,
    credit_history_months NUMERIC,
    fico_score NUMERIC,
    funding_ratio_pct NUMERIC,
    issue_year INTEGER,
    issue_month INTEGER,

    -- Preliminary prediction target
    default_target SMALLINT,

    -- Data integrity constraints
    CHECK (term_months IN (36, 60)),
    CHECK (default_target IN (0, 1)),
    CHECK (zero_income_flag IN (0, 1)),
    CHECK (negative_dti_flag IN (0, 1))
);













SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'creditiq'
AND table_name = 'loans';