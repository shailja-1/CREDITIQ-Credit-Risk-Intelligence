CREATE OR REPLACE VIEW creditiq.vw_executive_kpis AS

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS total_funded_usd,
    ROUND(AVG(funded_amnt), 2)
        AS avg_loan_usd,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    ROUND(SUM(total_rec_int), 2)
        AS interest_received_usd,
    COUNT(default_target) AS resolved_loans,
    SUM(default_target) AS charged_off_loans,
    ROUND(AVG(default_target) * 100, 2)
        AS charge_off_rate_pct
FROM creditiq.loans;





CREATE OR REPLACE VIEW creditiq.vw_grade_risk AS

SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    ROUND(AVG(int_rate), 2)
        AS avg_interest_rate_pct,
    COUNT(default_target) AS resolved_loans,
    SUM(default_target) AS charged_off_loans,
    ROUND(AVG(default_target) * 100, 2)
        AS charge_off_rate_pct
FROM creditiq.loans
GROUP BY grade;




CREATE OR REPLACE VIEW creditiq.vw_monthly_portfolio AS

SELECT
    issue_date,
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,
    ROUND(AVG(int_rate), 2)
        AS avg_interest_rate_pct,
    COUNT(default_target) AS resolved_loans,
    SUM(default_target) AS charged_off_loans,
    ROUND(AVG(default_target) * 100, 2)
        AS charge_off_rate_pct
FROM creditiq.loans
GROUP BY issue_date;



CREATE OR REPLACE VIEW creditiq.vw_geographic_risk AS

SELECT
    addr_state,
    COUNT(*) AS total_loans,
    ROUND(SUM(funded_amnt), 2)
        AS funded_amount_usd,
    ROUND(SUM(out_prncp), 2)
        AS outstanding_principal_usd,
    COUNT(default_target) AS resolved_loans,
    ROUND(AVG(default_target) * 100, 2)
        AS charge_off_rate_pct
FROM creditiq.loans
GROUP BY addr_state;


SELECT table_name
FROM information_schema.views
WHERE table_schema = 'creditiq'
ORDER BY table_name;


SELECT * FROM creditiq.vw_executive_kpis;