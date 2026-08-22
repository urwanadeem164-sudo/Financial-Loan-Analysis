# 💰 Financial Loan Analysis — MySQL

## 📌 Project Overview

This project performs an end-to-end **Financial Loan Portfolio Analysis using MySQL**.

The objective is to analyze loan applications, funded amounts, repayment performance, borrower characteristics, and credit-risk patterns to identify key business insights and factors associated with loan defaults.

The analysis covers **38,576 loan applications** and focuses on portfolio performance, borrower risk, loan characteristics, and geographic trends.

---

## 🎯 Business Objectives

The analysis aims to answer important financial and business questions:

* How large is the overall loan portfolio?
* What percentage of loans are performing vs. bad?
* How much money has been funded and received?
* Which loan grades have the highest default risk?
* Does borrower income affect loan performance?
* How does DTI relate to bad-loan rates?
* Are longer-term loans riskier?
* Which loan purposes have higher default rates?
* Which states have higher loan risk?
* Does loan amount affect default risk?
* How does interest rate relate to loan performance?
* What borrower and loan characteristics are associated with higher credit risk?

---

## 🗂️ Dataset

The project uses a financial loan dataset containing **38,576 loan records**.

### Key Columns

| Column             | Description                      |
| ------------------ | -------------------------------- |
| `id`               | Unique loan identifier           |
| `address_state`    | Borrower's state                 |
| `application_type` | Type of loan application         |
| `emp_length`       | Employment length                |
| `emp_title`        | Employment title                 |
| `grade`            | Loan credit grade                |
| `home_ownership`   | Borrower's home ownership status |
| `issue_date`       | Loan issue date                  |
| `loan_status`      | Current loan status              |
| `purpose`          | Purpose of the loan              |
| `term`             | Loan repayment term              |
| `annual_income`    | Borrower's annual income         |
| `dti`              | Debt-to-income ratio             |
| `int_rate`         | Interest rate                    |
| `loan_amount`      | Amount funded                    |
| `total_payment`    | Total amount received            |

---

## 🛠️ Tools & Technologies

* **MySQL**
* SQL
* Aggregate Functions
* `GROUP BY`
* `CASE WHEN`
* Subqueries
* Conditional Aggregation
* Date Functions
* Data Quality Checks
* Risk Analysis
* Exploratory Data Analysis

---

# 📊 Executive Portfolio KPIs

| KPI                     |           Result |
| ----------------------- | ---------------: |
| Total Loan Applications |       **38,576** |
| Total Funded Amount     | **$435,757,075** |
| Total Amount Received   | **$473,070,933** |
| Average Loan Amount     |   **$11,296.07** |
| Average Interest Rate   |       **12.05%** |
| Average DTI             |       **13.33%** |
| Good Loans              |       **33,243** |
| Bad Loans               |        **5,333** |
| Good Loan Percentage    |       **86.18%** |
| Bad Loan Percentage     |       **13.82%** |

---

# 🔍 Key Business Insights

## 1. Good vs. Bad Loans

The majority of loans are performing positively.

* **Good Loans:** 33,243 (**86.18%**)
* **Bad Loans:** 5,333 (**13.82%**)

However, bad loans represent approximately **$65.53M in funded loan exposure**, making credit-risk management an important consideration.

---

## 2. Loan Grade and Credit Risk

Loan grade shows one of the clearest relationships with loan performance.

| Grade | Bad Loan % | Average Interest Rate |
| ----- | ---------: | --------------------: |
| A     |  **5.70%** |                    7% |
| B     | **11.50%** |                   11% |
| C     | **16.02%** |                   14% |
| D     | **20.69%** |                   16% |
| E     | **24.80%** |                   18% |
| F     | **30.25%** |                   20% |
| G     | **31.31%** |                   21% |

The bad-loan rate increases substantially as the grade moves from **A to G**.

This indicates that lower-grade loans represent significantly higher observed credit risk.

---

## 3. Interest Rate and Risk

Interest rate also shows a strong relationship with bad-loan rates.

| Interest Rate | Bad Loan % |
| ------------- | ---------: |
| Below 10%     |  **6.25%** |
| 10%–15%       | **13.94%** |
| 15%–20%       | **23.07%** |
| 20%+          | **33.68%** |

Loans with interest rates of **20% or higher** have a substantially higher observed bad-loan rate than loans below 10%.

> This represents an observed association in the dataset and does not by itself establish that higher interest rates cause defaults.

---

## 4. Loan Term and Risk

| Loan Term | Bad Loan % |
| --------- | ---------: |
| 36 Months | **10.71%** |
| 60 Months | **22.34%** |

60-month loans have more than **twice the bad-loan rate** of 36-month loans.

This makes loan term an important variable for portfolio risk analysis.

---

## 5. Income and Loan Risk

| Annual Income | Bad Loan % |
| ------------- | ---------: |
| Below $30K    | **17.44%** |
| $30K–$50K     | **15.67%** |
| $50K–$75K     | **13.96%** |
| $75K–$100K    | **11.95%** |
| $100K+        | **10.37%** |

The analysis shows a clear downward pattern in observed bad-loan rates as borrower income increases.

Borrowers earning below $30K have a **17.44%** bad-loan rate, compared with **10.37%** for borrowers earning $100K or more.

---

## 6. Debt-to-Income Ratio and Risk

| DTI Category | Bad Loan % |
| ------------ | ---------: |
| Below 10%    | **11.99%** |
| 10%–20%      | **14.39%** |
| 20%–30%      | **15.59%** |

Higher DTI levels are associated with higher observed bad-loan rates.

---

## 7. Loan Amount and Risk

| Loan Amount | Bad Loan % |
| ----------- | ---------: |
| Below $5K   | **12.85%** |
| $5K–$10K    | **12.56%** |
| $10K–$15K   | **12.71%** |
| $15K–$20K   | **16.06%** |
| $20K+       | **17.25%** |

Larger loans show higher observed bad-loan rates, particularly for loans above **$15K**.

---

## 8. Loan Purpose and Risk

Small-business loans showed the highest observed bad-loan rate among the analyzed purposes.

| Loan Purpose       | Bad Loan % |
| ------------------ | ---------: |
| Small Business     | **25.62%** |
| Renewable Energy   | **18.09%** |
| Educational        | **15.87%** |
| House              | **15.57%** |
| Other              | **15.35%** |
| Moving             | **15.03%** |
| Medical            | **14.99%** |
| Debt Consolidation | **14.55%** |

Small-business loans therefore represent an area worth monitoring from a credit-risk perspective.

---

## 9. Geographic Risk

California had the largest loan volume:

* **6,894 applications**
* **$78.48M funded**

Among states with at least 100 loans, **Nevada** had the highest observed bad-loan rate at **20.95%**.

State-level comparisons should consider both loan volume and bad-loan percentage because very small sample sizes can produce unstable rates.

---

# 📈 Analysis Performed

The project includes analysis of:

### Portfolio Performance

* Total loan applications
* Total funded amount
* Total amount received
* Average loan amount
* Average interest rate
* Average DTI

### Credit Risk

* Good vs. bad loans
* Loan status
* Loan grade
* Interest-rate risk
* DTI risk
* Loan amount risk
* Loan-term risk

### Borrower Analysis

* Annual income
* Employment length
* Home ownership
* Application type

### Loan Characteristics

* Loan purpose
* Loan term
* Loan amount
* Interest rate

### Geographic Analysis

* State-wise applications
* State-wise funded amount
* State-wise bad-loan percentage

### Time Analysis

* Monthly loan trends
* Yearly loan trends

---

# 📁 Project Structure

```text
Financial-Loan-Analysis/
│
├── financial_loan_analysis.sql
├── README.md
│
└── data/
    └── financial_loan.csv
```

---

# 💡 Key Takeaways

The analysis identifies several important risk patterns:

1. **Lower loan grades are associated with substantially higher bad-loan rates.**
2. **Higher interest-rate categories have significantly higher observed bad-loan rates.**
3. **60-month loans carry considerably higher observed risk than 36-month loans.**
4. **Lower-income borrowers have higher observed bad-loan rates.**
5. **Higher DTI is associated with increased bad-loan rates.**
6. **Larger loans, particularly those above $15K, show higher observed bad-loan rates.**
7. **Small-business loans have a notably high bad-loan rate.**
8. **Geographic risk varies significantly across states.**

These findings demonstrate how SQL can be used to transform raw financial data into actionable business and risk insights.

---

# 🚀 Future Improvements

Potential extensions for this project include:

* Building an interactive **Power BI dashboard**
* Creating automated KPI reports
* Adding advanced SQL window functions
* Developing a loan-risk scoring model
* Performing statistical correlation analysis
* Building predictive models for loan default
* Adding more detailed time-series analysis
* Comparing portfolio performance across borrower segments

---

# 👩‍💻 Author

**Urwa Nadeem**

Data Analyst | SQL | Python | Power BI | Excel

This project was created as part of my **Data Analytics Portfolio** to demonstrate practical SQL, financial analysis, data exploration, and business intelligence skills.
