**Risk Exposure \& Concentration Analysis**



**Overview**

This project analyzes financial transaction data to identify risk concentration patterns across merchants, transaction categories, geographic regions, and time. The objective is to support risk-based prioritization by highlighting areas that drive a disproportionate share of total exposure and fraud activity.



**Data Source**

* Public credit card transactions dataset from Kaggle (Kartik Shenoy)
* Due to file size constraints, raw transaction data is not stored in this repository
* Dataset can be downloaded directly from Kaggle and reproduced using the included SQL queries



**Business Question**

* Where is financial risk most concentrated, and which entities should be prioritized for monitoring and investigation?



**Approach**

* Performed SQL-based aggregation on transaction-level data to create summarized risk views by:
*  	Merchant
*  	Category
*  	State
* &nbsp;	Month/Year
* Calculated key risk metrics including:
* &nbsp;	Total exposure
* &nbsp;	Fraud exposure
* &nbsp;	Transaction volume
* &nbsp;	Fraud rate
* Designed an executive-style Power BI dashboard using independent aggregated tables to ensure clarity and prevent scope misalignment.



**Dashboard Highlights**

* Primary Risk Drivers: Identifies primary contributors to total exposure. Combines exposure, fraud, and volume metrics to support targeted risk response.
* Exposure by Category \& State: Highlights concentration patterns across transaction types and geographies.
* Risk Exposure Trend Over Time: Shows directional movement in exposure and fraud activity.



**Key Insight**

* Risk exposure is highly concentrated, with a small subset of merchants and categories accounting for a disproportionate share of total and fraud-related exposure. This supports a risk-based allocation of monitoring and investigative resources rather than uniform oversight.



**Tools Used**

* SQL (SQLite)
* Power BI Desktop



**Notes**

* Transaction level data was intentionally aggregated prior to visualization to improve performance and ensure executive-friendly reporting.
* Dashboard design prioritizes clarity and decision-making over exploratory filtering.
