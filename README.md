# telco-customer-churn-analysis
Customer churn analysis using SQL and Power BI

## Overview
An analysis of customer churn for a telecom company, using SQL for the business questions and Power BI for the dashboard.

## Business Problem
Why are customers leaving, and how much revenue is at risk?

## Tools Used
- **SQL:** business questions and analysis
- **Excel:** data cleaning
- **Power BI:** dashboard and visualization

## Key Findings
- Churn rate is **26.54%** (1,869 of 7,043 customers).
- Monthly revenue lost is **$139,131**.
- Month-to-month contracts churn at **42.71%**, against 11.27% for one-year and 2.83% for two-year contracts.
- Customers with online security and tech support churn the least.
- Fiber optic customers churn the most, driven by high prices and low service quality.
- Customers on automatic payment churn less than those on manual payment.

## Recommendations
- Review fiber optic service. It has the highest churn, driven by high prices and low service quality.
- Align prices with service quality for each internet service type.
- Make automatic payment the main option, since those customers churn less. Keep other methods as supplementary.
- Strengthen online security and tech support, and bring other add-ons up to the same standard.
- Set up a first-year retention plan with welcome onboarding, check-in calls, free trials and rewards.
- Convert month-to-month customers to longer contracts by offering discounted rates or free add-on services for longer contracts.

## Dashboard Preview
![Dashboard](dashboard/dashboard%20preview.png.png)

## Repository Structure
- `data/`: raw and cleaned datasets
- `sql/`: SQL analysis queries
- `dashboard/`: Power BI file and dashboard preview
