use sales
-- 1. WHAT IS THE OVERALL CHURN RATE?
-- 1.1 TOTAL CUSTOMERS
select COUNT(*) as total_customers from [Group F project csv]

-- 1.2 CHURNED CUSTOMERS
select SUM (churn_flag) as churned_customers from [Group F project csv]

-- 1.3 OVERALL CHURNING RATE
select COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv]

--This explains that about 1/4 (1,869) of the total customers (7,043) have left the company.

-- 2. WHAT IS THE CHURN RATE PER CONTRACT TYPE?
-- 2.1 CHURN RATE PER MONTHLY CONTRACT
select format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate_Pmonth from [Group F project csv]
where [Contract] = 'month-to-month'

-- 2.2 CHURN RATE PER CONTRACT TYPE
select [Contract] , COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv]
group by Contract
order by SUM (churn_flag) * 1.0 / count(*) desc

--This explains that customers with flexible/shorter contract are less committed, probably due to the company services.

-- 3. HOW DOES CHURN VARY BY TENURE_GROUP?
-- CHURN RATE PER TENURE GROUP
select [Tenure_Group],COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv] 
group by Tenure_Group
order by SUM (churn_flag) * 1.0 / count(*) desc

--This shows that customers tend to leave the comopany more within their first year with the company, maybe they are not satisfied with the company's services.

-- 4. WHICH INTERNET SERVICE TYPE HAS THE HIGHEST CHURN?
-- INTERNET SERVICE WITH THE HIGHEST CHURN RATE
select top 1 [internet_service], COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv]
group by Internet_Service order by SUM (churn_flag) * 1.0 / count(*) desc

-- 4.2 CHURN RATE PER INTERNET SERVICE TYPE
select [internet_service], COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv]
group by Internet_Service order by SUM (churn_flag) * 1.0 / count(*) desc

--This expains that customers who use fiber optics as their internet service churn or leave the company even more than those with no internet service, which may be because of pricing, bad
--internet connection and online maintenance when using fibre optics or maybe those using fibre optics are not given appropriate treatment.
--Customers with no internet services churn the least, there's high probability they are inactive or not currntly using internet services.
--The company offers good phone services, since those that subscribed to only phone services without internet services churn the least.

-- 5. WHICH PAYMENT METHOD HAS THE HIGHEST CHURN?
-- CHURN RATE PER PAYMENT METHOD USED
select [Payment_Method], COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, format(SUM (churn_flag) * 1.0 / count(*), 'p2') as churn_rate from [Group F project csv]
group by Payment_Method order by SUM (churn_flag) * 1.0 / count(*) desc

--this explains that electronic check customers have higher churn, and so customers preferences in giving out their account details, security, location and complaints should be looked into.

-- 6. WHAT IS THE AVG MONTHLY CHARGE OF CHURNED VS RETAINED CUSTOMERS?
-- 6.1 AVERAGE MONTHLY CHARGE BY CHURN GROUP
select [Churn], cast(AVG(Monthly_Charges) as decimal(10,2)) as average_monthly_charge from [Group F project csv]
group by Churn order by Churn desc

-- 6.2 AVERAGE MONTHLY CHARGE OF CHURNED AND RETAINED CUSTOMERS
select case when Churn= 'yes' then 'Churned customers' else 'Retained customers' end as 'customer status', cast(AVG(Monthly_Charges) as decimal(10,2)) as average_monthly_charge from [Group F project csv]
group by Churn order by Churn desc

--This confirms that one of the reasons churned customers most likely leave is due to the high monthly charged price for the services offered, some of which may not worth the price.

-- 7. HOW MUCH MONTHLY REVENUE IS LOST TO CHURNED CUSTOMERS?
select SUM(monthly_charges) as monthly_revenue_lost from [Group F project csv] where Churn = 'yes'

--about 30% ($139,130.85) of total monthly charges ($456,116.6) is lost from churned customers.

-- 8. DO CUSTOMERS WITH TECH SUPPORT OR ONLINE SECURITY CHURN LESS?
-- 8.1 CHURN RATE VS TECH SUPPORT
select [tech_support],COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, cast(SUM (churn_flag) * 100.0 / count(*) as decimal(10,2)) as churn_rate from [Group F project csv]
group by Tech_Support order by SUM (churn_flag) * 1.0 / count(*) desc 

-- 8.2 CHURN RATE VS ONLINE SECURITY
select [Online_Security],COUNT(*) as total_customers, SUM (churn_flag) as churned_customers, cast(SUM (churn_flag) * 100.0 / count(*) as decimal(10,2)) as churn_rate from [Group F project csv]
group by Online_Security order by SUM (churn_flag) * 1.0 / count(*) desc 

--This explains that customers with the above add-on services churn less, indicating that these services should be put in high stead incoporation with other services.
--customers without these add-on services churn more, probably becuase they are not satisfied with the result of the few add-on services they subscribed for, regardless of the internet 
--service type.



