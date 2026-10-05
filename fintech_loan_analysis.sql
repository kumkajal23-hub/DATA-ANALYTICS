-- Fintech Loan Data Analysis
-- Table assumed: fintech_loans

SELECT COUNT(*) AS total_loans,
       SUM(Loan_Amount) AS total_loan_amount,
       AVG(Loan_Amount) AS avg_loan_amount,
       AVG(Interest_Rate) AS avg_interest_rate
FROM fintech_loans;

SELECT Loan_Type,
       COUNT(*) AS loans,
       SUM(Loan_Amount) AS total_loan_amount,
       AVG(Loan_Amount) AS avg_loan_amount,
       SUM(Outstanding_Amount) AS outstanding_amount
FROM fintech_loans
GROUP BY Loan_Type
ORDER BY total_loan_amount DESC;

SELECT City,
       COUNT(*) AS loans,
       SUM(Outstanding_Amount) AS outstanding_amount,
       SUM(CASE WHEN Loan_Status = 'Overdue' THEN 1 ELSE 0 END) AS overdue_loans
FROM fintech_loans
GROUP BY City
ORDER BY outstanding_amount DESC;

SELECT Credit_Risk,
       COUNT(*) AS customers,
       AVG(Loan_Amount) AS avg_loan_amount,
       AVG(Interest_Rate) AS avg_interest_rate
FROM fintech_loans
GROUP BY Credit_Risk
ORDER BY customers DESC;
