# Financial Fraud Detection & Transaction Pattern Analysis

## Project Overview
This project builds a machine learning model to detect fraudulent 
credit card transactions and quantifies the business impact of 
deploying such a model in a real banking environment.

## Business Problem
Credit card fraud causes billions in losses annually. Banks need 
automated systems that can detect fraud in real time while minimising 
false alarms that inconvenience legitimate customers.

## Dataset
- Source: Kaggle Credit Card Fraud Detection
- Size: 284,807 transactions
- Features: 31 columns (Time, V1-V28 PCA features, Amount, Class)
- Fraud Rate: 0.17% (492 fraud cases)

## Tools & Technologies
- Python (Pandas, NumPy, Scikit-learn, Imbalanced-learn)
- SQLite (Transaction pattern queries)
- Power BI (Interactive dashboard)
- Jupyter Notebook (VS Code)

## Project Structure
```
financial_fraud_detection/
├── data/
│   └── creditcard.csv
├── notebooks/
│   ├── 01_eda.ipynb
│   ├── 02_preprocessing.ipynb
│   ├── 03_model.ipynb
│   ├── 04_business_impact.ipynb
│   └── 05_sql_analysis.ipynb
├── sql/
│   └── fraud_queries.sql
├── dashboard/
│   └── fraud_dashboard.pbix
└── README.md
```

## Key Findings

### EDA Insights
- Fraud rate is only 0.17% — extreme class imbalance
- Fraud transactions peak at 2AM (1.71% fraud rate) and 11AM
- Fraudsters predominantly make small transactions under €10 
  (card testing behaviour)
- Transactions above €500 have highest fraud rate (0.38%)

### Model Results

| Model | Precision | Recall | F1 Score | ROC-AUC |
|-------|-----------|--------|----------|---------|
| Logistic Regression | 0.05 | 0.91 | 0.10 | 0.97 |
| Random Forest | 0.86 | 0.81 | 0.83 | 0.98 |

Random Forest selected as final model due to superior precision
and F1 score.

### Business Impact

| Metric | Value |
|--------|-------|
| Frauds Caught | 79 out of 98 (80.6%) |
| Cost Without Model | €11,977 |
| Cost With Model | €3,102 |
| Net Savings | €8,875 |
| Cost Reduction | 74.1% |

## Methodology
1. Exploratory Data Analysis — transaction patterns, fraud behaviour
2. Preprocessing — StandardScaler for Amount/Time, SMOTE for 
   class balancing (training data only)
3. Modelling — Logistic Regression baseline vs Random Forest
4. Evaluation — Precision, Recall, F1, ROC-AUC, Confusion Matrix
5. Business Impact — financial cost analysis before vs after model
6. SQL Analysis — pattern queries on SQLite database
7. Dashboard — Power BI interactive visualisation

## Why Random Forest Over Logistic Regression
Logistic Regression achieved high recall (0.91) but extremely low 
precision (0.05) — flagging 19 innocent customers for every real 
fraud. Random Forest balanced both metrics achieving 0.86 precision 
and 0.81 recall, making it production-viable.

## Limitations
- V1-V28 features are PCA masked — business interpretation not 
  possible for these features
- Dataset is from European cardholders — model may need retraining 
  for other regions
- Static dataset — real production models require continuous retraining