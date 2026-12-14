SELECT COUNT(*) AS total_loans
FROM creditiq.loans;





EXPLAIN ANALYZE
SELECT *
FROM creditiq.loans
WHERE issue_date = '2015-12-01;






CREATE INDEX idx_loans_issue_date
ON creditiq.loans (issue_date);

CREATE INDEX idx_loans_status
ON creditiq.loans (loan_status);

CREATE INDEX idx_loans_grade
ON creditiq.loans (grade);

CREATE INDEX idx_loans_state
ON creditiq.loans (addr_state);




ANALYZE creditiq.loans;



EXPLAIN ANALYZE
SELECT *
FROM creditiq.loans
WHERE issue_date = '2015-12-01';
