##Merchant Concentration (Top 25)

SELECT
	merchant,
	count(*) as txn_count,
	sum(amt) as total_exposure,
	sum(case when is_fraud=1 then amt else 0 end) as fraud_exposure,
	sum(case when is_fraud=1 then 1 else 0 end) as fraud_txn_count
FROM transactions
group by merchant
order by total_exposure DESC
LIMIT 25;

---

##Category Concentration

SELECT
	category,
	count(*) as txn_count,
	sum(amt) as total_exposure,
	sum(case when is_fraud=1 then amt else 0 end) as fraud_exposure,
	sum(case when is_fraud=1 then 1 else 0 end) as fraud_txn_count
FROM transactions
group by category
order by total_exposure DESC;

---

##State Concentration

SELECT
	state,
	count(*) as txn_count,
	sum(amt) as total_exposure,
	sum(case when is_fraud=1 then amt else 0 end) as fraud_exposure,
	sum(case when is_fraud=1 then 1 else 0 end) as fraud_txn_count
FROM transactions
group by state
order by total_exposure DESC;

---

##Time Trend

SELECT
	substr(trans_date_trans_time,1,instr(trans_date_trans_time, ' ')-1)as year_month,
	count(*) as txn_count,
	sum(amt) as total_exposure,
	sum(case when is_fraud=1 then amt else 0 end) as fraud_exposure,
	sum(case when is_fraud=1 then 1 else 0 end) as fraud_txn_count
from transactions
group by year_month
order by year_month DESC;




