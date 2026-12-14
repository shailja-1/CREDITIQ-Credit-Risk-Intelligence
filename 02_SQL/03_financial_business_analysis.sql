-- KPI 1: Total loan portfolio

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amnt), 2) AS total_requested_usd,
    ROUND(SUM(funded_amnt), 2) AS total_funded_usd,
    ROUND(AVG(funded_amnt), 2) AS average_loan_usd
FROM creditiq.loans;


-- KPI 2: Weighted average interest rate

SELECT
    ROUND(
        SUM(int_rate * funded_amnt)
        / NULLIF(SUM(funded_amnt)
            FILTER (WHERE int_rate IS NOT NULL), 0),
        2
    ) AS weighted_interest_rate_pct
FROM creditiq.loans;




-- KPI 3: Historical repayment performance

SELECT
    ROUND(SUM(total_pymnt), 2)
        AS total_payments_received_usd,

    ROUND(SUM(total_rec_prncp), 2)
        AS principal_received_usd,

    ROUND(SUM(total_rec_int), 2)
        AS interest_received_usd,

    ROUND(SUM(recoveries), 2)
        AS recoveries_usd,

    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd

FROM creditiq.loans;




-- KPI 4: Resolved loan charge-off rate

SELECT
    COUNT(*) AS resolved_loans,

    COUNT(*) FILTER (
        WHERE default_target = 1
    ) AS charged_off_loans,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE default_target = 1
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS charge_off_rate_pct

FROM creditiq.loans
WHERE default_target IS NOT NULL;



-- Credit grade portfolio distribution

SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,
    ROUND(AVG(int_rate), 2)
        AS avg_interest_rate_pct,
    ROUND(AVG(fico_score), 2)
        AS avg_fico_score,
    ROUND(AVG(dti), 2)
        AS avg_dti
FROM creditiq.loans
GROUP BY grade
ORDER BY grade;


-- Credit risk by grade

SELECT
    grade,
    COUNT(*) AS resolved_loans,

    COUNT(*) FILTER (
        WHERE default_target = 1
    ) AS charged_off_loans,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE default_target = 1
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS charge_off_rate_pct

FROM creditiq.loans
WHERE default_target IS NOT NULL
GROUP BY grade
ORDER BY grade;



-- Credit grade and DTI risk matrix

WITH risk_segments AS (
    SELECT
        grade,
        default_target,
        CASE
            WHEN dti IS NULL THEN 'Unknown'
            WHEN dti < 15 THEN '01. Below 15%'
            WHEN dti < 25 THEN '02. 15-25%'
            WHEN dti < 35 THEN '03. 25-35%'
            ELSE '04. 35% and above'
        END AS dti_band

    FROM creditiq.loans
    WHERE default_target IS NOT NULL
)

SELECT
    grade,
    dti_band,
    COUNT(*) AS resolved_loans,

    SUM(default_target) AS charged_off_loans,

    ROUND(
        AVG(default_target) * 100, 2
    ) AS charge_off_rate_pct

FROM risk_segments
GROUP BY grade, dti_band
HAVING COUNT(*) >= 100
ORDER BY grade, dti_band;




-- Financial performance by credit grade

SELECT
    grade,
    COUNT(*) AS resolved_loans,

    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,

    ROUND(SUM(total_pymnt), 2)
        AS payments_received_usd,

    ROUND(SUM(total_rec_int), 2)
        AS interest_received_usd,

    ROUND(SUM(total_pymnt - funded_amnt), 2)
        AS gross_cash_result_usd,

    ROUND(
        SUM(total_pymnt - funded_amnt)
        / NULLIF(SUM(funded_amnt), 0) * 100,
        2
    ) AS gross_cash_return_pct

FROM creditiq.loans
WHERE default_target IS NOT NULL
GROUP BY grade
ORDER BY grade;




-- Principal recovery analysis

SELECT
    grade,

    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,

    ROUND(SUM(total_rec_prncp), 2)
        AS principal_received_usd,

    ROUND(
        SUM(total_rec_prncp)
        / NULLIF(SUM(funded_amnt), 0) * 100,
        2
    ) AS principal_recovery_pct,

    ROUND(SUM(recoveries), 2)
        AS post_charge_off_recoveries_usd

FROM creditiq.loans
WHERE default_target IS NOT NULL
GROUP BY grade
ORDER BY grade;




-- Risk vs return matrix

WITH grade_performance AS (

    SELECT
        grade,
        COUNT(*) AS resolved_loans,

        ROUND(
            AVG(default_target) * 100, 2
        ) AS charge_off_rate_pct,

        ROUND(AVG(int_rate), 2)
            AS avg_interest_rate_pct,

        ROUND(
            SUM(total_pymnt - funded_amnt)
            / NULLIF(SUM(funded_amnt), 0) * 100,
            2
        ) AS gross_cash_return_pct,

        ROUND(SUM(funded_amnt), 2)
            AS funded_amount_usd

    FROM creditiq.loans
    WHERE default_target IS NOT NULL
    GROUP BY grade
)

SELECT *,
    DENSE_RANK() OVER (
        ORDER BY gross_cash_return_pct DESC NULLS LAST
    ) AS return_rank,

    DENSE_RANK() OVER (
        ORDER BY charge_off_rate_pct ASC NULLS LAST
    ) AS risk_rank

FROM grade_performance
ORDER BY grade;




-- Annual loan origination trends

SELECT
    issue_year,
    COUNT(*) AS total_loans,

    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,

    ROUND(AVG(funded_amnt), 2)
        AS avg_loan_amount_usd,

    ROUND(AVG(int_rate), 2)
        AS avg_interest_rate_pct

FROM creditiq.loans
GROUP BY issue_year
ORDER BY issue_year;




-- Year-over-year funded amount growth

WITH annual_portfolio AS (
    SELECT
        issue_year,
        SUM(funded_amnt) AS funded_amount
    FROM creditiq.loans
    GROUP BY issue_year
),

growth_analysis AS (
    SELECT *,
        LAG(funded_amount) OVER (
            ORDER BY issue_year
        ) AS previous_year_amount

    FROM annual_portfolio
)

SELECT
    issue_year,
    ROUND(funded_amount, 2)
        AS funded_amount_usd,

    ROUND(previous_year_amount, 2)
        AS previous_year_amount_usd,

    ROUND(
        (funded_amount - previous_year_amount)
        / NULLIF(previous_year_amount, 0) * 100,
        2
    ) AS yoy_growth_pct

FROM growth_analysis
ORDER BY issue_year;



-- Vintage credit risk analysis

SELECT
    issue_year,
    term_months,

    COUNT(*) AS total_loans,

    COUNT(default_target)
        AS resolved_loans,

    SUM(default_target)
        AS charged_off_loans,

    ROUND(
        AVG(default_target) * 100, 2
    ) AS resolved_charge_off_rate_pct,

    ROUND(
        COUNT(default_target) * 100.0
        / NULLIF(COUNT(*), 0), 2
    ) AS resolution_rate_pct

FROM creditiq.loans
GROUP BY issue_year, term_months
ORDER BY issue_year, term_months;






-- Geographic portfolio analysis

SELECT
    addr_state,
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    COUNT(default_target) AS resolved_loans,
    SUM(default_target) AS charged_off_loans,
    ROUND(AVG(default_target) * 100, 2)
        AS charge_off_rate_pct
FROM creditiq.loans
GROUP BY addr_state
ORDER BY funded_amount_usd DESC;





-- Geographic portfolio concentration

WITH state_portfolio AS (
    SELECT
        addr_state,
        SUM(funded_amnt) AS funded_amount
    FROM creditiq.loans
    GROUP BY addr_state
)

SELECT
    addr_state,
    ROUND(funded_amount, 2)
        AS funded_amount_usd,

    ROUND(
        funded_amount /
        NULLIF(SUM(funded_amount) OVER (), 0)
        * 100, 2
    ) AS portfolio_share_pct,

    DENSE_RANK() OVER (
        ORDER BY funded_amount DESC
    ) AS state_rank

FROM state_portfolio
ORDER BY state_rank;




-- Delinquency analysis

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    ROUND(AVG(funded_amnt), 2)
        AS avg_loan_amount_usd
FROM creditiq.loans
WHERE loan_status IN (
    'Late (16-30 days)',
    'Late (31-120 days)',
    'In Grace Period',
    'Default'
)
GROUP BY loan_status
ORDER BY outstanding_principal_usd DESC;




-- Historical principal shortfall

SELECT
    grade,
    COUNT(*) AS charged_off_loans,

    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,

    ROUND(SUM(total_rec_prncp), 2)
        AS principal_recovered_usd,

    ROUND(SUM(funded_amnt - total_rec_prncp), 2)
        AS principal_shortfall_usd,

    ROUND(SUM(recoveries), 2)
        AS subsequent_recoveries_usd,

    ROUND(
        SUM(funded_amnt - total_rec_prncp)
        / NULLIF(SUM(funded_amnt), 0) * 100,
        2
    ) AS principal_shortfall_pct

FROM creditiq.loans
WHERE default_target = 1
GROUP BY grade
ORDER BY grade;


-- Delinquency analysis

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    ROUND(AVG(funded_amnt), 2)
        AS avg_loan_amount_usd
FROM creditiq.loans
WHERE loan_status IN (
    'Late (16-30 days)',
    'Late (31-120 days)',
    'In Grace Period',
    'Default'
)
GROUP BY loan_status
ORDER BY outstanding_principal_usd DESC;




-- Historical principal shortfall

SELECT
    grade,
    COUNT(*) AS charged_off_loans,

    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,

    ROUND(SUM(total_rec_prncp), 2)
        AS principal_recovered_usd,

    ROUND(SUM(funded_amnt - total_rec_prncp), 2)
        AS principal_shortfall_usd,

    ROUND(SUM(recoveries), 2)
        AS subsequent_recoveries_usd,

    ROUND(
        SUM(funded_amnt - total_rec_prncp)
        / NULLIF(SUM(funded_amnt), 0) * 100,
        2
    ) AS principal_shortfall_pct

FROM creditiq.loans
WHERE default_target = 1
GROUP BY grade
ORDER BY grade;