# Retail Sales Forecasting & Business Analytics

An end-to-end Data Science project integrating PostgreSQL, Python, Machine Learning, and Power BI to forecast retail sales and generate actionable business insights.

## Project Overview

This project analyzes over 1 million historical sales records across 1,115 Rossmann retail stores to understand sales patterns, evaluate promotional strategies, and predict future daily sales.

## Business Objectives

- Identify key factors associated with retail sales.
- Analyze promotional performance, seasonality, and store characteristics.
- Develop machine learning models for daily sales forecasting.
- Support inventory, staffing, and promotional planning through data-driven insights.

## Tech Stack

| Category | Technologies |
|---|---|
| Programming | Python, SQL |
| Database | PostgreSQL, SQLAlchemy |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Machine Learning | Scikit-learn, XGBoost |
| Business Intelligence | Power BI, DAX |
| Development | Jupyter Notebook, Git, GitHub |

## Dataset

The project uses the [Rossmann Store Sales dataset](https://www.kaggle.com/competitions/rossmann-store-sales/data).

- Historical sales records: 1,017,209
- Number of stores: 1,115
- Historical period: January 2013 – July 2015
- External test records: 41,088

The dataset includes sales, promotions, store characteristics, assortment strategies, competition information, and holiday indicators.

Raw datasets are excluded from this repository and can be downloaded from Kaggle.

## Project Architecture

```text
Raw CSV Data
     |
     +---- Exploratory Data Analysis
     |          |
     |     Business Insights
     |
     +---- PostgreSQL Database
                |
          SQL Data Validation
                |
          SQL Business Analysis
                |
          Data Retrieval & JOIN
                |
          Preprocessing
                |
          Feature Engineering
                |
          Chronological Split
                |
          Model Training & Evaluation
                |
          Sales Predictions

Power BI Dashboard
     |
Business KPIs & Decision Support
```

## PostgreSQL Integration

A relational database was implemented to manage historical sales and store metadata.

### Database Tables

| Table | Description | Records |
|---|---|---:|
| stores | Store characteristics and metadata | 1,115 |
| sales | Historical daily sales observations | 1,017,209 |

The database uses primary keys and a composite key to maintain data integrity.

SQL operations include:

- Table creation and data ingestion
- Data quality validation
- Duplicate detection
- JOIN operations
- Aggregations and subqueries
- Common Table Expressions (CTEs)
- Window functions
- Business KPI calculations

## Exploratory Data Analysis

The analysis investigates:

- Sales distribution
- Promotional performance
- Store type and assortment performance
- Monthly and yearly sales trends
- Holiday and weekday sales patterns
- High-performing and low-performing stores

### Key Business Insights

- Promotional days were associated with approximately 38.8% higher average daily sales among open stores.
- Store Type B recorded the highest average daily sales.
- Assortment B recorded approximately 30.5% higher average daily sales than Assortment A.
- December recorded the strongest average daily sales performance.
- Store-specific characteristics, promotions, and calendar patterns were important predictive factors.

These findings represent observational associations rather than established causal relationships.

## Machine Learning

### Preprocessing and Feature Engineering

- Missing value handling
- Categorical feature encoding
- Calendar feature extraction
- Feature selection
- Open-store filtering
- Consistent training and test transformations

### Evaluation Strategy

A chronological train-test split was used instead of random sampling to simulate real-world forecasting conditions.

| Dataset | Period |
|---|---|
| Training | January 2013 – January 29, 2015 |
| Evaluation | January 30, 2015 – July 31, 2015 |

Approximately 80% of observations were used for training and 20% for evaluation.

### Model Performance

| Model | R² | MAE |
|---|---:|---:|
| **Random Forest** | **0.8788** | **717.77** |
| XGBoost | 0.6208 | 1,343.34 |
| Decision Tree | 0.3636 | 1,747.94 |
| Gradient Boosting | 0.3436 | 1,786.71 |
| Linear Regression | 0.2118 | 1,966.74 |

Random Forest achieved the best performance among the evaluated models.

- **R²:** 0.8788
- **MAE:** 717.77
- **RMSE:** 1,066.79

These metrics were calculated on chronological holdout observations for open stores.

### Feature Importance

Random Forest identified the following as influential predictive features:

- Store ID
- Promotional status
- Day of the week
- Month
- Store type

Feature importance provides insight into model behavior but does not establish causal relationships.

## Power BI Dashboard

An interactive business intelligence dashboard supports the exploration of:

- Revenue and sales KPIs
- Promotional performance
- Store-level performance
- Seasonal sales trends
- Customer and sales patterns

The dashboard complements the machine learning pipeline by translating analytical findings into business-oriented visualizations.

## Repository Structure

```text
Retail-Sales-Forecasting/
|
├── notebooks/
│   ├── 01_database_setup.ipynb
│   ├── 02_exploratory_data_analysis.ipynb
│   └── 03_postgresql_model_building.ipynb
|
├── sql/
│   ├── schema.sql
│   ├── data_validation.sql
│   └── business_analysis.sql
|
├── dashboard/
├── requirements.txt
├── .gitignore
└── README.md
```

## Installation and Setup

### 1. Install dependencies

```bash
pip install -r requirements.txt
```

### 2. Download the dataset

Download the Rossmann Store Sales dataset from Kaggle and place the following files in the local dataset directory:

```text
datasets/
├── train.csv
├── store.csv
└── test.csv
```

### 3. Configure PostgreSQL

Install PostgreSQL and create the project database:

```sql
CREATE DATABASE rossmann_retail;
```

Connect to the database and execute `sql/schema.sql` to create the required tables.

The PostgreSQL password is requested at runtime using Python's getpass() and is not hardcoded in the notebooks.

### 4. Run the project

Execute the notebooks in the following order:

1. Database setup and data ingestion
2. Exploratory data analysis
3. PostgreSQL-based model building and evaluation

The SQL validation and business analysis scripts can be executed after data ingestion.

## Business Recommendations

- Evaluate targeted promotions during low-demand periods.
- Optimize inventory and staffing around seasonal sales patterns.
- Investigate the characteristics of high-performing stores.
- Assess assortment strategies through controlled business experiments.
- Use sales forecasts to support operational planning.

## Limitations and Future Improvements

- Observational analysis cannot establish causal promotional effects.
- Store ID dependence may limit generalization to unseen stores.
- The chronological holdout is used for model comparison rather than independent final testing.
- Rolling time-series cross-validation could improve evaluation robustness.
- Historical lag features and rolling statistics could improve forecasting performance.
- The 2015 historical dataset covers only January to July, limiting full-year comparisons.

## Author

**Swarnali Mollick**

MSc AI and Data Engineering — Ca’ Foscari University of Venice

[LinkedIn](https://www.linkedin.com/in/s-mollick/) | [GitHub](https://github.com/itsmeSwarnali) | [Portfolio](https://swarnalimollick.vercel.app)