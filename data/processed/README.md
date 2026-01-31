# Processed Data Files

## Overview
This directory contains cleaned and transformed data for the DS105 Group Project analyzing the relationship between education spending and student performance.

**Generated on:** 2026-01-31 22:52:14

## Files

### 1. integrated_data.csv
**Description:** Main integrated dataset combining World Bank education spending data with PISA student performance scores.

**Records:** 264
**Countries:** 33
**Years:** 8 PISA cycles (2000-2022)

**Key Variables:**
- Education spending (World Bank)
- PISA scores (math, reading, science)
- Derived metrics (averages, changes, categories)

**Use case:** General analysis, exploratory data analysis, visualization

---

### 2. complete_cases.csv
**Description:** Subset of integrated_data containing only records where ALL variables are non-null (no missing values).

**Records:** 161
**Completeness:** 61.0% of main dataset
**Countries:** 33

**Use case:** Regression analysis, correlation studies, statistical modeling (requires complete data)

---

### 3. country_summary.csv
**Description:** Aggregate statistics by country, including averages, ranges, and trends over all available years.

**Records:** 33 countries
**Variables:** 23

**Key Metrics:**
- Average spending and PISA scores
- Min/max values and ranges
- Standard deviations
- Average year-over-year changes
- Data completeness rates

**Use case:** Cross-country comparisons, identifying high/low performers, country profiles

---

### 4. data_dictionary.csv
**Description:** Variable definitions and metadata for all datasets.

---

## Data Sources

### World Bank
- **Indicator:** SE.XPD.TOTL.GD.ZS (Government expenditure on education, total % of GDP)
- **Source:** UNESCO Institute for Statistics
- **Coverage:** 2000-2022 (filtered to PISA years)

### OECD PISA
- **Assessment:** Programme for International Student Assessment
- **Domains:** Mathematics, Reading, Science
- **Cycles:** 2000, 2003, 2006, 2009, 2012, 2015, 2018, 2022

## Country Sample

**Total countries:** 33

**Countries with complete data (all 8 PISA cycles):**
- Finland
- Switzerland
- Poland
- Sweden
- Czech Republic
- Norway
- Iceland
- Hungary
- Latvia
- Portugal
- Italy
- Mexico

## Missing Data

### integrated_data.csv
- Contains all available data (including records with some missing values)
- Missing values preserved as empty cells for transparency
- Total null values: 998

### complete_cases.csv
- Contains ONLY records with all variables present
- No missing values in core variables (spending, math, reading, science)
- Change variables may be null for first year per country

## Usage Notes

1. **For regression analysis:** Use complete_cases.csv to avoid issues with missing data
2. **For trend analysis:** Use integrated_data.csv to maximize temporal coverage
3. **For country comparisons:** Use country_summary.csv for aggregated metrics
4. **For visualizations:** Any file can be used depending on analysis needs

## Column Definitions

See data_dictionary.csv for complete variable descriptions.

## Quality Checks

- ✅ No duplicate country-year combinations
- ✅ Country names standardized across datasets
- ✅ PISA years validated (2000, 2003, 2006, 2009, 2012, 2015, 2018, 2022)
- ✅ Data types validated
- ✅ Range checks performed (spending 0-15%, PISA scores 0-1000)

## Contact

DS105 Group Project - The Outliers
