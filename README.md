# Customer Churn Prediction & Business Analytics

## Project Overview

Customer churn is one of the most important business challenges faced by subscription-based industries, particularly telecommunications. Understanding why customers discontinue their services allows businesses to identify retention opportunities and make better data-driven decisions.

This project analyzes customer behaviour and predicts customer churn using **Python, SQL, Machine Learning, and Power BI**.

The objective is to identify patterns associated with customer churn, develop predictive models to identify customers at risk of leaving, and translate analytical findings into actionable business recommendations.

## Problem Statement

Customer acquisition involves significant costs, making customer retention an important business priority.

This project investigates the following questions:

- Which customer segments experience the highest churn?
- What customer characteristics and service-related factors are associated with churn?
- Can machine learning models identify customers who are likely to leave?
- How can businesses use these findings to improve customer retention?

## Dataset

**Dataset:** IBM Telco Customer Churn Dataset

**Source:** [Kaggle – Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

The dataset contains customer-level information covering:

- Demographics
- Customer tenure
- Contract types
- Payment methods
- Internet and additional services
- Monthly and total charges
- Customer churn status

**Dataset size after cleaning:** 7,032 customer records.

**Target variable:** `Churn`

- `Yes` – Customer discontinued the service.
- `No` – Customer continued the service.

## Project Structure

```text
Customer Churn Analysis/
│
├── 01_cleaning.ipynb
├── 02_eda.ipynb
├── 03_model.ipynb
│
├── cleaned_customer_churn.csv
│
├── sql/
│   ├── 01_churn_analysis.sql
│   ├── customer_churn.ctl
│   └── sql_README.md
│
└── README.md
```

The Power BI dashboard is developed separately using the cleaned dataset.

## Objectives

### 1. Data Cleaning and Preparation

- Load and inspect the original dataset.
- Handle missing and invalid values.
- Convert columns to appropriate data types.
- Remove duplicate records.
- Prepare the cleaned dataset for analysis and modelling.

### 2. Exploratory Data Analysis (EDA)

- Examine overall customer churn distribution.
- Investigate churn across different contract types.
- Analyze customer tenure and spending behaviour.
- Explore demographic and service-related churn patterns.
- Identify customer segments with elevated churn rates.

### 3. SQL Analytics

Use Oracle SQL to investigate customer behaviour and answer business questions.

Analysis includes:

- Overall churn distribution.
- Churn by contract type.
- Churn by payment method.
- Churn by senior citizen status.
- Churn across tenure groups.
- Monthly and total charges by churn status.
- Churn by internet service.
- Churn by technical support and online security subscriptions.
- Combined customer segment analysis.

### 4. Machine Learning

Develop and evaluate classification models to predict customer churn.

Models implemented:

- Logistic Regression
- Random Forest

Model evaluation metrics:

- Accuracy
- Precision
- Recall
- F1-score
- ROC-AUC

Customer risk segmentation is also performed using predicted churn probabilities.

### 5. Business Intelligence and Visualization

Develop an interactive Power BI dashboard to communicate analytical findings and support business decision-making.

## Technologies Used

| Category | Tools |
|---|---|
| Programming | Python |
| Data Manipulation | Pandas, NumPy |
| Data Visualization | Matplotlib |
| Machine Learning | Scikit-learn |
| Database | Oracle Database, SQL |
| Data Import | SQL*Loader |
| Dashboarding | Microsoft Power BI |
| Development Environment | Jupyter Notebook |

## Project Workflow

```text
Raw Dataset
     ↓
Data Cleaning and Preparation
     ↓
Exploratory Data Analysis
     ↓
SQL-Based Business Analysis
     ↓
Machine Learning and Evaluation
     ↓
Customer Risk Segmentation
     ↓
Power BI Dashboard
     ↓
Business Insights and Recommendations
```

## Key Findings

The analysis identified several patterns associated with customer churn.

### Overall Churn

- Total customers: 7,032
- Churned customers: 1,869
- Retained customers: 5,163
- Overall churn rate: **26.58%**

### Contract Type

| Contract Type | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.28% |
| Two year | 2.85% |

Month-to-month customers demonstrate substantially higher churn than customers with longer-term contracts.

### Customer Tenure

| Tenure Group | Churn Rate |
|---|---:|
| 0–12 months | 47.68% |
| 13–24 months | 28.71% |
| 25–48 months | 20.39% |
| 49–72 months | 9.51% |

Customers with shorter tenure exhibit higher churn rates, highlighting the importance of early customer engagement and retention.

### Payment Method

| Payment Method | Churn Rate |
|---|---:|
| Electronic check | 45.29% |
| Mailed check | 19.20% |
| Bank transfer (automatic) | 16.73% |
| Credit card (automatic) | 15.25% |

Electronic-check customers have the highest observed churn rate among the payment categories.

### Internet Service

| Internet Service | Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 19.00% |
| No internet service | 7.43% |

Fiber-optic customers exhibit a higher churn rate than the other internet-service categories.

### Additional Service-Related Findings

- Customers without technical support have a churn rate of 41.65%, compared with 15.20% among customers subscribed to technical support.
- Customers without online security have a churn rate of 41.78%, compared with 14.64% among subscribed customers.
- Average monthly charges are higher among churned customers (74.44) than retained customers (61.31).

These findings represent observed associations and should not be interpreted as evidence of causation.

## Machine Learning Results

Logistic Regression and Random Forest were implemented to predict customer churn.

### Model Performance

**Logistic Regression – Baseline**

| Metric | Score |
|---|---:|
| Accuracy | 80% |
| Precision (Churn) | 64% |
| Recall (Churn) | 57% |
| F1-score (Churn) | 0.61 |
| ROC-AUC | 0.836 |

**Random Forest**

| Metric | Score |
|---|---:|
| Accuracy | 79.25% |
| Recall (Churn) | 51% |

A threshold-adjusted Logistic Regression model was also evaluated to improve the identification of customers likely to churn.

At a classification threshold of 0.40:

| Metric | Score |
|---|---:|
| Accuracy | 78.25% |
| Precision (Churn) | 57.69% |
| Recall (Churn) | 68.18% |
| F1-score (Churn) | 0.625 |

The threshold-adjusted model improves churn recall compared with the baseline Logistic Regression model, while accepting a reduction in overall accuracy.

*Note: The reported risk segmentation and actual churn rates are based on the 1,407 observations in the model's test set.*

## Customer Risk Segmentation

Customers in the test set were grouped into four risk categories based on their predicted churn probabilities.

| Risk Segment | Customers | Actual Churn Rate |
|---|---:|---:|
| Low | 855 | 10.53% |
| Medium | 339 | 41.30% |
| High | 205 | 66.83% |
| Very High | 8 | 87.50% |

The observed churn rate increases across the risk categories, indicating that the model's segmentation distinguishes groups with different levels of actual churn.

## Power BI Dashboard

An interactive three-page Power BI dashboard was developed.

### Page 1 – Executive Dashboard

Provides an overview of customer churn through:

- Total customer count.
- Churned and retained customer counts.
- Overall churn rate.
- Customer churn distribution.
- Churn rate by contract type.
- Churn rate by customer tenure.
- Key business findings.

### Page 2 – Churn Drivers

Examines factors associated with customer churn through:

- Churn rate by payment method.
- Churn rate by internet service.
- Churn rate by technical support subscription.
- Churn rate by online security subscription.
- Average monthly charges by churn status.
- Churn rate by senior citizen status.

### Page 3 – Risk Segmentation

Focuses on identifying and understanding customer groups with elevated churn risk through:

- Customer distribution by predicted risk segment.
- Actual churn rate by predicted risk segment.
- Customer count by risk segment and churn status.
- Churn rate across contract and internet-service combinations.
- Analysis of a high-churn customer segment.
- Retention recommendations.

## Key Business Recommendations

Based on the observed patterns, the following strategies could be considered:

1. **Strengthen early-tenure retention:** Develop onboarding and engagement initiatives for customers during their first year.

2. **Encourage longer-term contracts:** Explore incentives and service benefits that encourage customers to move from month-to-month contracts to longer-term subscriptions.

3. **Prioritize high-risk customers:** Use model-generated churn probabilities to identify customers who may benefit from targeted retention campaigns.

4. **Review payment experiences:** Investigate whether the electronic-check payment experience is associated with customer dissatisfaction or increased churn.

5. **Evaluate additional service adoption:** Examine the relationship between technical support, online security subscriptions, and customer retention.

6. **Develop targeted retention strategies:** Prioritize customer segments exhibiting particularly high observed churn rates rather than relying exclusively on overall churn statistics.

## Future Improvements

Potential extensions to the project include:

- Hyperparameter tuning and cross-validation.
- Additional classification models, including XGBoost.
- Improved feature engineering.
- Model explainability using SHAP.
- More robust probability calibration.
- Integration of predictions into an interactive application.
- Deployment using Streamlit.
- Development of a repeatable customer churn prediction pipeline.

## Author

**Eeshani Chakraborty**

M.Sc. Data Science  
St. Xavier's College (Autonomous), Kolkata


