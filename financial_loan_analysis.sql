CREATE DATABASE bank_loan_analysis;
select * from bank_loan_analysis.financial_loan_utf8;
SELECT COUNT(*) AS total_records
FROM bank_loan_analysis.financial_loan_utf8;
DESCRIBE bank_loan_analysis.financial_loan_utf8;
SHOW COLUMNS FROM bank_loan_analysis.financial_loan_utf8;
ALTER TABLE bank_loan_analysis.financial_loan_utf8
RENAME COLUMN `ï»¿id` TO id;
SHOW COLUMNS FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    SUM(id IS NULL) AS missing_id,
    SUM(address_state IS NULL) AS missing_address_state,
    SUM(application_type IS NULL) AS missing_application_type,
    SUM(emp_length IS NULL) AS missing_emp_length,
    SUM(emp_title IS NULL) AS missing_emp_title,
    SUM(grade IS NULL) AS missing_grade,
    SUM(home_ownership IS NULL) AS missing_home_ownership,
    SUM(issue_date IS NULL) AS missing_issue_date,
    SUM(loan_status IS NULL) AS missing_loan_status,
    SUM(purpose IS NULL) AS missing_purpose,
    SUM(term IS NULL) AS missing_term,
    SUM(annual_income IS NULL) AS missing_annual_income,
    SUM(dti IS NULL) AS missing_dti,
    SUM(int_rate IS NULL) AS missing_int_rate,
    SUM(loan_amount IS NULL) AS missing_loan_amount,
    SUM(total_payment IS NULL) AS missing_total_payment
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids,
    COUNT(*) - COUNT(DISTINCT id) AS duplicate_ids
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    COUNT(*) AS total_loan_records,
    COUNT(DISTINCT id) AS unique_loans,
    MIN(loan_amount) AS minimum_loan,
    MAX(loan_amount) AS maximum_loan,
    ROUND(AVG(loan_amount), 2) AS average_loan,
    ROUND(AVG(annual_income), 2) AS average_income,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) 
                              FROM bank_loan_analysis.financial_loan_utf8), 2) AS percentage
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY loan_status
ORDER BY total_loans DESC;
SELECT 
    grade,
    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY grade
ORDER BY grade;
SELECT 
    purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY purpose
ORDER BY total_loans DESC;
SELECT 
    COUNT(id) AS total_loan_applications
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    SUM(loan_amount) AS total_funded_amount
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    SUM(total_payment) AS total_amount_received
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8;
SELECT 
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM bank_loan_analysis.financial_loan_utf8;
SELECT
    CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
        ELSE 'Other'
    END AS loan_category,
    COUNT(*) AS total_loans
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY loan_category
ORDER BY total_loans DESC;
SELECT
    CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
        ELSE 'Other'
    END AS loan_category,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*) * 100.0 / 
        (SELECT COUNT(*) 
         FROM bank_loan_analysis.financial_loan_utf8),
        2
    ) AS percentage
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY loan_category;
SELECT
    SUM(loan_amount) AS good_loan_funded_amount
FROM bank_loan_analysis.financial_loan_utf8
WHERE loan_status IN ('Fully Paid', 'Current');
SELECT
    SUM(loan_amount) AS bad_loan_funded_amount
FROM bank_loan_analysis.financial_loan_utf8
WHERE loan_status = 'Charged Off';
SELECT
    CASE
        WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
        WHEN loan_status = 'Charged Off' THEN 'Bad Loan'
    END AS loan_category,
    
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti

FROM bank_loan_analysis.financial_loan_utf8
WHERE loan_status IN ('Fully Paid', 'Current', 'Charged Off')

GROUP BY loan_category;
SELECT
    DATE_FORMAT(issue_date, '%Y-%m') AS month,
    COUNT(*) AS total_loan_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY month;
SELECT
    DATE_FORMAT(issue_date, '%Y-%m') AS month,

    SUM(
        CASE
            WHEN loan_status IN ('Fully Paid', 'Current')
            THEN 1 ELSE 0
        END
    ) AS good_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY month;
SELECT
    DATE_FORMAT(issue_date, '%Y-%m') AS month,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY month;
SELECT
    loan_status,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY loan_status
ORDER BY total_loans DESC;
SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY grade
ORDER BY grade;
SELECT
    grade,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY grade
ORDER BY grade;
SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY purpose
ORDER BY total_loans DESC;
SELECT
    purpose,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY purpose
ORDER BY bad_loan_percentage DESC;
SELECT
    home_ownership,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(annual_income), 2) AS average_income,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY home_ownership
ORDER BY total_loans DESC;
SELECT
    home_ownership,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY home_ownership
ORDER BY bad_loan_percentage DESC;
SELECT
    emp_length,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(annual_income), 2) AS average_income,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY emp_length
ORDER BY total_loans DESC;
SELECT
    emp_length,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY emp_length
ORDER BY bad_loan_percentage DESC;
SELECT
    CASE
        WHEN annual_income < 30000 THEN 'Below 30K'
        WHEN annual_income < 50000 THEN '30K - 50K'
        WHEN annual_income < 75000 THEN '50K - 75K'
        WHEN annual_income < 100000 THEN '75K - 100K'
        ELSE '100K+'
    END AS income_group,

    COUNT(*) AS total_loans,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(dti), 2) AS average_dti,
    ROUND(AVG(int_rate), 2) AS average_interest_rate

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY income_group
ORDER BY 
    MIN(annual_income);
SELECT
    CASE
        WHEN annual_income < 30000 THEN 'Below 30K'
        WHEN annual_income < 50000 THEN '30K - 50K'
        WHEN annual_income < 75000 THEN '50K - 75K'
        WHEN annual_income < 100000 THEN '75K - 100K'
        ELSE '100K+'
    END AS income_group,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY income_group
ORDER BY 
    MIN(annual_income);
SELECT
    CASE
        WHEN dti < 10 THEN 'Low DTI'
        WHEN dti < 20 THEN 'Medium DTI'
        WHEN dti < 30 THEN 'High DTI'
        ELSE 'Very High DTI'
    END AS dti_category,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY dti_category
ORDER BY MIN(dti);
SELECT
    MIN(dti) AS minimum_dti,
    MAX(dti) AS maximum_dti,
    ROUND(AVG(dti), 4) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8;
SELECT
    CASE
        WHEN dti < 0.10 THEN 'Below 10%'
        WHEN dti < 0.20 THEN '10% - 20%'
        WHEN dti < 0.30 THEN '20% - 30%'
        ELSE '30%+'
    END AS dti_category,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY dti_category
ORDER BY MIN(dti);
SELECT
    address_state,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY address_state
ORDER BY total_loans DESC;
SELECT
    address_state,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY address_state
HAVING COUNT(*) >= 100
ORDER BY bad_loan_percentage DESC;
SELECT
    term,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY term
ORDER BY term;
SELECT
    term,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY term
ORDER BY term;
SELECT
    CASE
        WHEN loan_amount < 5000 THEN 'Below 5K'
        WHEN loan_amount < 10000 THEN '5K - 10K'
        WHEN loan_amount < 15000 THEN '10K - 15K'
        WHEN loan_amount < 20000 THEN '15K - 20K'
        ELSE '20K+'
    END AS loan_amount_category,

    COUNT(*) AS total_loans,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY loan_amount_category
ORDER BY MIN(loan_amount);
SELECT
    CASE
        WHEN loan_amount < 5000 THEN 'Below 5K'
        WHEN loan_amount < 10000 THEN '5K - 10K'
        WHEN loan_amount < 15000 THEN '10K - 15K'
        WHEN loan_amount < 20000 THEN '15K - 20K'
        ELSE '20K+'
    END AS loan_amount_category,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8

GROUP BY loan_amount_category
ORDER BY MIN(loan_amount);
SELECT
    CASE
        WHEN int_rate < 0.10 THEN 'Below 10%'
        WHEN int_rate < 0.15 THEN '10% - 15%'
        WHEN int_rate < 0.20 THEN '15% - 20%'
        ELSE '20%+'
    END AS interest_rate_category,

    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY interest_rate_category
ORDER BY MIN(int_rate);
SELECT
    application_type,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount,
    ROUND(AVG(int_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY application_type;
SELECT
    application_type,
    COUNT(*) AS total_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8
GROUP BY application_type
ORDER BY bad_loan_percentage DESC;
SELECT
    YEAR(issue_date) AS loan_year,
    COUNT(*) AS total_loans,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_received_amount,
    ROUND(AVG(loan_amount), 2) AS average_loan_amount
FROM bank_loan_analysis.financial_loan_utf8
GROUP BY YEAR(issue_date)
ORDER BY loan_year;
SELECT
    COUNT(*) AS total_loan_applications,

    SUM(loan_amount) AS total_funded_amount,

    SUM(total_payment) AS total_amount_received,

    ROUND(AVG(loan_amount), 2) AS average_loan_amount,

    ROUND(AVG(int_rate) * 100, 2) AS average_interest_rate,

    ROUND(AVG(dti) * 100, 2) AS average_dti,

    SUM(
        CASE
            WHEN loan_status IN ('Fully Paid', 'Current')
            THEN 1 ELSE 0
        END
    ) AS good_loans,

    SUM(
        CASE
            WHEN loan_status = 'Charged Off'
            THEN 1 ELSE 0
        END
    ) AS bad_loans,

    ROUND(
        SUM(
            CASE
                WHEN loan_status IN ('Fully Paid', 'Current')
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS good_loan_percentage,

    ROUND(
        SUM(
            CASE
                WHEN loan_status = 'Charged Off'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS bad_loan_percentage

FROM bank_loan_analysis.financial_loan_utf8;