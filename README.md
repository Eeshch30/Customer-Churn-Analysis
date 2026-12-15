# Customer Churn Prediction & Business Analytics

## 1. Project Overview

Customer churn is an important business problem for subscription-based industries, particularly telecommunications, where retaining existing customers is often more cost-effective than acquiring new ones.

This project analyzes customer behaviour and develops machine learning models to predict customer churn using exploratory data analysis (EDA), SQL analytics, statistical analysis, and data visualization.

The primary objective is to identify customer characteristics and behavioural patterns associated with churn, estimate the likelihood of individual customers leaving, and translate the findings into actionable business recommendations.

The project follows an end-to-end analytical workflow, beginning with data preparation and exploratory analysis and progressing towards predictive modelling, customer risk segmentation, and business intelligence reporting.

## 2. Business Problem

Telecommunication companies face the challenge of identifying customers who are likely to discontinue their subscriptions.

Identifying potential churners in advance can help businesses:

- Develop targeted customer-retention strategies.
- Identify customers who may require additional support.
- Understand the factors associated with customer dissatisfaction.
- Prioritize high-risk customers.
- Reduce potential revenue losses.

This project approaches churn prediction as a binary classification problem, where the objective is to predict whether a customer will leave the service.

## 3. Dataset

**Source:** [Telco Customer Churn Dataset – Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

The dataset contains information about telecommunications customers, including demographic characteristics, subscription details, service usage, payment methods, and churn status.

- Total observations: 7,043
- Total features: 21
- Target variable: `Churn`

The target variable has two possible outcomes:

- `Yes`: Customer discontinued the service.
- `No`: Customer continued using the service.

After data cleaning and preparation, 7,032 customer records were retained for analysis.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA and machine learning |
| Pandas & NumPy | Data manipulation and numerical computation |
| Matplotlib & Seaborn | Exploratory data visualization |
| Scikit-learn | Machine learning and model evaluation |
| Oracle SQL | Data querying and business analysis |
| SQL*Loader | Importing the cleaned dataset into Oracle |
| Power BI | Interactive business intelligence dashboard |
| Jupyter Notebook | Analysis and model development |

## 5. Project Workflow

The project was divided into the following stages:

1. Data loading and inspection
2. Data cleaning and preprocessing
3. Exploratory Data Analysis
4. SQL-based business analysis
5. Feature preparation and machine learning
6. Model evaluation and threshold adjustment
7. Customer risk segmentation
8. Power BI dashboard development
9. Business interpretation and recommendations

## 6. Data Cleaning and Preprocessing

The initial dataset was inspected for missing values, inconsistent data types, duplicate records, and invalid entries.

The preprocessing stage included:

- Handling missing and blank values.
- Converting numerical variables into appropriate data types.
- Removing records with invalid or missing total charges where necessary.
- Encoding categorical variables for machine learning.
- Preparing the target variable for binary classification.
- Separating features and target variables.
- Splitting the dataset into training and testing sets.

After cleaning, the final dataset contained 7,032 observations.

## 7. Exploratory Data Analysis (EDA)

EDA was conducted to understand customer behaviour and identify patterns associated with churn.

The analysis examined the relationship between churn and several customer attributes.

### Key Findings

**Contract Type**

Month-to-month customers exhibited a substantially higher churn rate than customers with longer-term contracts.

| Contract Type | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.28% |
| Two year | 2.85% |

This suggests that customers without long-term contractual commitments are considerably more likely to discontinue their subscriptions.

**Payment Method**

Electronic check users recorded the highest churn rate.

| Payment Method | Churn Rate |
|---|---:|
| Electronic check | 45.29% |
| Mailed check | 19.20% |
| Bank transfer (automatic) | 16.73% |
| Credit card (automatic) | 15.25% |

**Internet Service**

Customers using fibre-optic internet exhibited a higher churn rate than DSL customers.

| Internet Service | Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 19.00% |
| No internet service | 7.43% |

**Technical Support**

Customers without technical support were more likely to churn.

| Technical Support | Churn Rate |
|---|---:|
| No | 41.65% |
| Yes | 15.20% |
| No internet service | 7.43% |

**Monthly Charges**

Customers who churned had higher average monthly charges than customers who remained.

| Customer Group | Average Monthly Charges |
|---|---:|
| Churned | 74.44 |
| Retained | 61.31 |

These observations suggest that contract duration, payment method, service type, technical support, and monthly charges are important variables to investigate when studying customer churn.

## 8. SQL-Based Business Analysis

Oracle SQL was used to perform additional business analysis on the cleaned customer dataset.

The cleaned data was imported into an Oracle database using SQL*Loader.

SQL queries were developed to examine:

- Overall customer churn distribution.
- Churn rates across contract types.
- Payment-method-based churn patterns.
- Churn across internet service categories.
- The relationship between technical support and churn.
- Average monthly charges among churned and retained customers.
- Revenue distribution across customer groups.

The SQL analysis provided an additional perspective on the findings obtained during Python-based EDA.

## 9. Machine Learning

The problem was approached as a binary classification task.

Two classification algorithms were implemented:

### Logistic Regression

Logistic Regression was used as a baseline classification model to estimate the probability of customer churn.

It also provides a relatively interpretable approach for understanding the relationship between customer characteristics and churn probability.

### Random Forest

Random Forest was implemented as an additional classification model.

As an ensemble learning algorithm, it combines multiple decision trees and can capture nonlinear relationships and interactions between features.

### Model Evaluation

The models were evaluated using:

- Accuracy
- Precision
- Recall
- F1-score
- Confusion Matrix
- ROC-AUC

Since customer churn datasets can have imbalanced target classes, accuracy alone is insufficient for evaluating model performance.

### Why Recall Matters

In customer-retention applications, failing to identify a customer who is actually going to churn can result in a missed opportunity for intervention.

Recall measures the proportion of actual churners correctly identified by the model.

A model with high accuracy but low churn recall may correctly classify most retained customers while failing to identify a substantial proportion of customers who are about to leave.

However, precision is also important because incorrectly identifying customers as high-risk may lead to unnecessary retention campaigns and additional costs.

The choice of classification threshold therefore involves balancing the cost of missed churners against the cost of unnecessary interventions.

### Model Comparison

The following table summarizes the reported baseline model results.

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 80.00% | 79.25% |
| Churn Precision | 64.00% | 57.69% |
| Churn Recall | 57.00% | 51.00% |
| Churn F1-score | 61.00% | 62.5% |

## 10. Classification Threshold Adjustment

The default classification threshold of 0.50 was subsequently adjusted to 0.40 to investigate the effect of threshold selection on churn identification.

The adjusted threshold produced the following results:

| Metric | Threshold = 0.40 |
|---|---:|
| Accuracy | 78.25% |
| Churn Precision | 57.69% |
| Churn Recall | 68.18% |
| Churn F1-score | 62.50% |
| ROC-AUC | 0.8362 |

Lowering the classification threshold increased the proportion of actual churners identified by the model, although it also resulted in a reduction in precision and overall accuracy.

This illustrates the trade-off between identifying more potential churners and generating additional false-positive predictions.

## 11. Customer Risk Segmentation

Predicted churn probabilities were used to divide customers into different risk categories.

The objective was to move beyond binary classification and create customer segments that could support targeted retention strategies.

### Risk Segment Results

| Risk Segment | Customers | Churn Rate | Average Predicted Probability |
|---|---:|---:|---:|
| Low | 855 | 10.50% | 9.60% |
| Medium | 339 | 41.30% | 45.40% |
| High | 205 | 66.80% | 68.50% |
| Very High | 8 | 87.50% | 82.60% |

The results indicate that customers assigned to higher-risk segments generally exhibited higher observed churn rates.

This segmentation can help businesses prioritize retention efforts according to predicted customer risk.

## 12. Power BI Dashboard

Power BI was used to develop an interactive dashboard to present the findings of the customer churn analysis.

The dashboard translates the results obtained through Python and SQL into a visual reporting format.

The dashboard includes an executive overview and additional analytical views to help examine customer churn patterns.

### Dashboard Screenshots

The following section contains screenshots of the Power BI dashboard.

#### 1. Executive Overview 

<img width="1920" height="1080" alt="Screenshot (201)" src="https://github.com/user-attachments/assets/a23d2563-f1cf-4cc4-bebf-944fec82440e" />

#### 2. Customer Churn Analysis

<img width="1920" height="1080" alt="Screenshot (202)" src="https://github.com/user-attachments/assets/9351d773-82d0-4c58-bb9e-4fa2a3cb1ec2" />

#### 3. Customer Risk Segmentation

<img width="1920" height="1080" alt="Screenshot (203)" src="https://github.com/user-attachments/assets/865d7cee-d048-4e99-a86b-aea063f8f883" />

## 13. Business Recommendations

Based on the findings, the following recommendations can be considered:

**1. Focus on Month-to-Month Customers**

Customers with month-to-month contracts exhibit considerably higher churn rates. Targeted retention offers and incentives for longer-term subscriptions may help improve customer retention.

**2. Investigate Electronic Check Users**

The high churn rate among electronic check users suggests that payment-related customer behaviour deserves further investigation.

**3. Improve Technical Support**

Customers without technical support exhibit higher churn rates. Improving customer assistance and service quality may help address potential dissatisfaction.

**4. Monitor High-Risk Customers**

The predicted churn probabilities can be used to identify customers who may benefit from proactive retention interventions.

**5. Review Pricing and Service Quality**

The higher average monthly charges among churned customers suggest that pricing and perceived service value should be investigated further.

These recommendations represent possible business interventions based on observed patterns, rather than proven causal effects.

## 14. Limitations and Further Improvements

Although the project demonstrates an end-to-end churn analysis workflow, several limitations remain.

- The analysis uses a single telecommunications dataset and may not generalize to other industries.
- The dataset contains limited information about customer satisfaction, competitor offerings, and external market conditions.
- Observational relationships do not establish causality.
- Classification performance depends on the selected decision threshold.
- Model performance should ideally be assessed through stratified cross-validation rather than relying exclusively on a single train-test split.
- Probability calibration should be evaluated to determine whether predicted churn probabilities accurately reflect observed churn frequencies.
- Further investigation of feature importance, model interpretability, and customer-level retention strategies could improve the analysis.

### Potential Data Leakage Considerations

Data leakage occurs when information unavailable at prediction time is inadvertently used during model training or evaluation.

Preprocessing operations, including imputation, scaling, and encoding, should be fitted using training data only and applied to the test data through an appropriate pipeline.

Feature selection and hyperparameter tuning should also be performed without using information from the final test set.

These considerations are important for obtaining a realistic estimate of how the model may perform on previously unseen customers.

## 15. Conclusion

This project demonstrates an end-to-end approach to customer churn analysis by combining exploratory data analysis, SQL-based business analysis, machine learning, and business intelligence reporting.

The analysis identified several customer characteristics associated with higher churn rates, including contract type, payment method, internet service, technical support, and monthly charges.

Logistic Regression and Random Forest were implemented to predict customer churn, while threshold adjustment and probability-based risk segmentation were explored to support customer-retention decisions.

The integration of Python, Oracle SQL, and Power BI provided experience in multiple stages of the data analytics workflow, from data preparation and statistical analysis to predictive modelling and business reporting.

The project also highlights the importance of evaluating classification models using appropriate metrics and interpreting predictive results within their business context.

## 16. Repository Structure

```text
Customer-Churn-Analysis/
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
│   ├── customer_churn.log
│   └── sql_README.md
│
├── dashboard/
|   ├── Power BI dashboard
│   └── screenshots
│
├── README.md
└── .gitignore
```

## 17. Author

**Eeshani Chakraborty**

M.Sc. Data Science

GitHub: [Eeshch30](https://github.com/Eeshch30)
