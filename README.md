[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/nbUfoLSy)

## Group Project DS105A - The Outliers

## 📘 Project Overview

**The Education Efficiency Paradox** is a group data science project developed for DS105A – Data for Data Science at the London School of Economics. The project investigates a central policy question in education economics: 

**does higher public spending on education translate into better student outcomes?**  

Using internationally comparable data on education expenditure and PISA performance between 2012 and 2022, we examine whether countries that invest more in education systematically achieve higher average student performance, or whether differences in outcomes instead reflect variation in efficiency and allocation rather than spending levels alone.

To address this question, we combine two complementary measures of education investment — education expenditure as a share of GDP and per-student education expenditure in USD (PPP) — with average PISA scores across a sample of 33 OECD countries. Our analysis highlights substantial heterogeneity in outcomes at similar spending levels and shows that higher expenditure is neither a necessary nor a sufficient condition for strong student performance. We further document important data-coverage constraints that shape which countries can be included in different empirical specifications and explicitly account for these limitations in our interpretation.

All analysis is conducted in Python using Jupyter notebooks and is fully reproducible from raw data to final visualisations. Key findings and figures are presented on the accompanying project website.


## 👥 Authors

- Nina Giammarina (@ninagiammaria)

- Zehan Wang (@Zelda-W)

- Aleksandra Warda (@awarda739)

- Barbara Spaczynska (@spaczynska)

This project was developed by the DS105A group “The Outliers.”
All team members contributed to data collection, transformation, analysis, and the design of the final website.

## 📂 Repository Structure
```output
/
group-project-ds105a-2025-the-outliers/
├── data/
│   ├── processed/
│   │   ├── complete_cases.csv
│   │   ├── country_summary.csv
│   │   ├── country_summary.json
│   │   ├── data_dictionary.csv
│   │   ├── data_gaps_report.csv
│   │   ├── data_summary_report.md
│   │   ├── database_documentation.md
│   │   ├── database_schema.sql
│   │   ├── education_analysis.db
│   │   ├── education_data_flat.json
│   │   ├── education_data_nested.json
│   │   ├── integrated_data.csv
│   │   ├── manual_data_template.csv
│   │   ├── metadata.json
│   │   ├── README.md
│   │   └── worldbank_education_expenditure.csv
│   └── raw/
│       ├── oecd_expenditure_per_student/
│       ├── pisa_time_trends/
│       ├── worldbank_spending/
│       ├── OECD.EDU.IMEP_DSD_EAG_UOE_FIN@DF_UOE_INDIC....xlsx
│       └── Time trends.xlsx
├── docs/
├── images/
├── reflections/
├── .gitignore
└── education_research_site.html

```
##  ▶️ How to Run the Project

### 1) Required Libraries:
The project uses Python 3.12 and standard data-science libraries. Install the required packages with:

pip install pandas numpy matplotlib seaborn scipy scikit-learn geopandas adjustText

The main imports used throughout the notebooks are:

import pandas as pd

import sqlite3

import matplotlib.pyplot as plt

import seaborn as sns

import numpy as np

from scipy import stats

from sklearn.linear_model import LinearRegression

from sklearn.metrics import r2_score

import geopandas as gpd

from adjustText import adjust_text

### 2) Notebook execution order

The repository is organised around three core notebooks that reflect a standard data-science workflow:

NB01 – Data Collection
Collects raw education spending and PISA data from OECD and World Bank sources and stores them in a structured, country–year format.

NB02 – Data Transformation
Cleans, harmonises, and merges the datasets, resolving inconsistencies across sources and constructing an analysis-ready SQLite database.

NB03 – Data Analysis
Conducts exploratory analysis, coverage comparisons, regression analysis, and visualisation, including cross-sectional comparisons and pandemic-period analysis.
The final results are summarised and visualised on the project website.

### 3) API keys
No API keys are required. All data is drawn from publicly available OECD and World Bank sources and is stored locally once collected.

### 📟 AI tools usage

AI tools were used in this project strictly as coding and technical assistance, **not as a substitute for analytical reasoning or interpretation.** Specifically, AI was employed to help debug and refine Python and SQL code, including checking syntax, verifying logic, and improving robustness. When errors arose, screenshots of error messages and outputs were provided to the AI assistant to facilitate accurate diagnosis and resolution. AI support was also used to help structure and implement visualisations, ensure consistency across notebooks, and assist with the technical development of the project website, including layout and code integration. All analytical decisions, methodological choices, data interpretation, and substantive conclusions were made by the authors, with AI serving solely as a support tool to improve efficiency and reduce technical friction.


