\# Oracle SQL – Customer Churn Analysis



\## Overview



This folder contains the Oracle SQL component of the Customer Churn Analysis project. The analysis uses the IBM Telco Customer Churn dataset to investigate customer churn patterns and identify customer segments associated with higher churn rates.



\*\*Database:\*\* Oracle Database XE 21c  

\*\*SQL tool:\*\* SQL\*Plus  

\*\*Data import tool:\*\* SQL\*Loader  

\*\*Schema:\*\* `CHURN\_USER`  

\*\*Table:\*\* `CUSTOMER\_CHURN`  

\*\*Records:\*\* 7,032



\## Files



| File | Description |

|---|---|

| `customer\_churn.ctl` | SQL\*Loader control file used to import the CSV dataset. |

| `01\_churn\_analysis.sql` | Twelve SQL queries covering churn distribution, customer characteristics, service usage, revenue and customer segmentation. |

| `sql\_README.md` | Documentation for the SQL workflow. |



\## Database Setup



1\. Install Oracle Database XE 21c and SQL\*Plus.

2\. Create a local database user named `CHURN\_USER` in the `XEPDB1` pluggable database.

3\. Grant the user the required permissions to connect and create tables.

4\. Connect to the database using:



&#x20;  ```sql

&#x20;  CONNECT CHURN\_USER/<YOUR\_PASSWORD>@localhost:1521/XEPDB1

&#x20;  ```



&#x20;  Replace `<YOUR\_PASSWORD>` with your own database password. Do not publish your password or credentials.



\## Table Creation



The `CUSTOMER\_CHURN` table contains the following columns:



\- CustomerID

\- Gender

\- SeniorCitizen

\- Partner

\- Dependents

\- Tenure

\- PhoneService

\- MultipleLines

\- InternetService

\- OnlineSecurity

\- OnlineBackup

\- DeviceProtection

\- TechSupport

\- StreamingTV

\- StreamingMovies

\- Contract

\- PaperlessBilling

\- PaymentMethod

\- MonthlyCharges

\- TotalCharges

\- Churn



The table uses appropriate Oracle data types, including `VARCHAR2`, `NUMBER(1)`, `NUMBER(3)` and `NUMBER(10,2)`.



\## Data Import Using SQL\*Loader



The cleaned dataset, `cleaned\_customer\_churn.csv`, is stored in the project root directory.



The control file specifies the column mapping, comma-separated fields, optional double-quote enclosure and header-row skipping.



Run SQL\*Loader from the project root directory:



```bash

sqlldr userid=CHURN\_USER/<YOUR\_PASSWORD>@localhost:1521/XEPDB1 control=sql/customer\_churn.ctl log=sql/customer\_churn.log bad=sql/customer\_churn.bad

```



Replace `<YOUR\_PASSWORD>` with your database password.



The import successfully loaded \*\*7,032 records\*\* into `CUSTOMER\_CHURN`, with no rejected rows.



\## Running the Analysis



Connect to Oracle SQL\*Plus using the `CHURN\_USER` account and ensure that the active database service is `XEPDB1`.



From SQL\*Plus, execute:



```sql

@sql/01\_churn\_analysis.sql

```



The script contains twelve analyses:



1\. Overall churn distribution

2\. Churn by contract type

3\. Churn by payment method

4\. Churn by senior citizen status

5\. Churn by tenure group

6\. Monthly and total charges by churn status

7\. Monthly revenue associated with churn

8\. Churn by internet service

9\. Churn by technical support

10\. Churn by contract and internet service

11\. Churn by online security

12\. High-priority customer segment analysis



\## Key Findings



\- Overall customer churn rate: \*\*26.58%\*\*.

\- Month-to-month customers had a churn rate of \*\*42.71%\*\*, compared with \*\*2.85%\*\* for two-year contract customers.

\- Electronic-check customers had the highest payment-method churn rate at \*\*45.29%\*\*.

\- Customers without technical support had a churn rate of \*\*41.65%\*\*.

\- Customers without online security had a churn rate of \*\*41.78%\*\*.

\- Month-to-month fiber-optic customers had a churn rate of \*\*54.61%\*\*.

\- A combined segment consisting of month-to-month fiber-optic customers without technical support or online security had a churn rate of \*\*60.70%\*\*.



These findings represent associations in the dataset and should not be interpreted as evidence of causation.



\## Purpose



This SQL component demonstrates relational database operations, data aggregation, conditional calculations, grouping, filtering and customer segmentation as part of a broader data analytics project.



