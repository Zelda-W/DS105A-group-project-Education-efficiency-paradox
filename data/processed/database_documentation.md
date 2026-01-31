# Education Analysis Database Documentation

## Database Information
- **File:** education_analysis.db
- **Location:** data/processed/
- **Size:** 300.00 KB
- **Created:** 2026-01-31 18:44:05
- **Format:** SQLite 3

## Tables Overview

### country_completeness
**Records:** 33
**Columns:** 16

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
total_years                    INTEGER         
spending_available             INTEGER         
math_available                 INTEGER         
reading_available              INTEGER         
science_available              INTEGER         
spending_rate                  REAL            
math_rate                      REAL            
reading_rate                   REAL            
science_rate                   REAL            
overall_available              INTEGER         
overall_rate                   REAL            
complete_records               INTEGER         
partial_records                INTEGER         
recommended_for_analysis       INTEGER         
```

### country_mapping
**Records:** 33
**Columns:** 4

**Schema:**
```sql
pisa_name                      TEXT            
wb_code                        TEXT            
wb_name                        TEXT            
standard_name                  TEXT            
```

### data_lineage
**Records:** 7
**Columns:** 6

**Schema:**
```sql
Stage                          TEXT            
Notebook                       TEXT            
Input                          TEXT            
Output                         TEXT            
Records                        TEXT            
Key Actions                    TEXT            
```

### integrated_data
**Records:** 264
**Columns:** 7

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
year                           INTEGER         
spending_gdp                   REAL            
math_score                     REAL            
reading_score                  REAL            
science_score                  REAL            
```

### integrated_data_enhanced
**Records:** 264
**Columns:** 16

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
year                           INTEGER         
spending_gdp                   REAL            
math_score                     REAL            
reading_score                  REAL            
science_score                  REAL            
average_pisa_score             REAL            
spending_category              TEXT            
spending_change                REAL            
score_change                   REAL            
spending_direction             TEXT            
score_direction                TEXT            
expenditure_usd_ppp_per_student REAL            
expenditure_pct_gdp_per_capita REAL            
spending_efficiency            REAL            
```

### oecd_expenditure_clean
**Records:** 102
**Columns:** 5

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
year                           INTEGER         
expenditure_pct_gdp_per_capita REAL            
expenditure_usd_ppp_per_student REAL            
```

### oecd_expenditure_raw
**Records:** 578
**Columns:** 5

**Schema:**
```sql
country                        TEXT            
year                           INTEGER         
measure                        TEXT            
unit_info                      TEXT            
value                          REAL            
```

### pisa_clean
**Records:** 264
**Columns:** 6

**Schema:**
```sql
country_code                   TEXT            
country_name                   TEXT            
year                           INTEGER         
math_score                     REAL            
reading_score                  REAL            
science_score                  REAL            
```

### pisa_raw
**Records:** 264
**Columns:** 5

**Schema:**
```sql
country_name                   TEXT            
year                           INTEGER         
math_score                     REAL            
reading_score                  REAL            
science_score                  REAL            
```

### view_complete_cases
**Records:** 161
**Columns:** 13

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
year                           INTEGER         
spending_gdp                   REAL            
math_score                     REAL            
reading_score                  REAL            
science_score                  REAL            
average_pisa_score             REAL            
spending_category              TEXT            
spending_change                REAL            
score_change                   REAL            
spending_direction             TEXT            
score_direction                TEXT            
```

### view_country_summary
**Records:** 33
**Columns:** 23

**Schema:**
```sql
country                        TEXT            
country_code                   TEXT            
total_years                    INTEGER         
first_year                     INTEGER         
last_year                      INTEGER         
avg_spending                   REAL            
min_spending                   REAL            
max_spending                   REAL            
std_spending                   REAL            
spending_obs                   INTEGER         
avg_pisa_score                 REAL            
min_pisa_score                 REAL            
max_pisa_score                 REAL            
std_pisa_score                 REAL            
pisa_obs                       INTEGER         
avg_math                       REAL            
avg_reading                    REAL            
avg_science                    REAL            
avg_spending_change            REAL            
avg_score_change               REAL            
spending_range                 REAL            
score_range                    REAL            
completeness_rate              REAL            
```

### view_year_trends
**Records:** 8
**Columns:** 21

**Schema:**
```sql
year                           INTEGER         
n_countries                    INTEGER         
mean_spending                  REAL            
median_spending                REAL            
std_spending                   REAL            
min_spending                   REAL            
max_spending                   REAL            
spending_obs                   INTEGER         
mean_pisa_score                REAL            
median_pisa_score              REAL            
std_pisa_score                 REAL            
min_pisa_score                 REAL            
max_pisa_score                 REAL            
pisa_obs                       INTEGER         
mean_math                      REAL            
mean_reading                   REAL            
mean_science                   REAL            
mean_spending_change           REAL            
mean_score_change              REAL            
spending_cv                    REAL            
score_cv                       REAL            
```

### worldbank_clean
**Records:** 264
**Columns:** 5

**Schema:**
```sql
country_code                   TEXT            
country_name                   TEXT            
year                           INTEGER         
spending_gdp                   REAL            
indicator_id                   TEXT            
```

### worldbank_raw
**Records:** 805
**Columns:** 5

**Schema:**
```sql
country_code                   TEXT            
country_name                   TEXT            
year                           INTEGER         
spending_gdp                   REAL            
indicator_id                   TEXT            
```

### year_completeness
**Records:** 8
**Columns:** 8

**Schema:**
```sql
year                           INTEGER         
total_countries                INTEGER         
spending_complete              INTEGER         
math_complete                  INTEGER         
reading_complete               INTEGER         
science_complete               INTEGER         
min_complete                   INTEGER         
completeness_rate              REAL            
```

## Usage Examples

### Python (pandas)
```python
import pandas as pd
import sqlite3

# Connect to database
conn = sqlite3.connect('data/processed/education_analysis.db')

# Query data
df = pd.read_sql_query('''
    SELECT country, year, spending_gdp, average_pisa_score
    FROM integrated_data_enhanced
    WHERE year >= 2015
    ORDER BY country, year
''', conn)

conn.close()
```

### SQL (Direct Query)
```sql
-- Get top 10 countries by average PISA score
SELECT 
    country,
    avg_pisa_score,
    avg_spending
FROM view_country_summary
ORDER BY avg_pisa_score DESC
LIMIT 10;
```

## Key Tables for Analysis

1. **integrated_data_enhanced** - Main analysis table with all features
2. **view_complete_cases** - Records with no missing values (for regression)
3. **view_country_summary** - Country-level aggregates
4. **view_year_trends** - Year-level aggregates
5. **country_mapping** - Country name standardization lookup

## Data Lineage

1. **Raw tables:** worldbank_raw, pisa_raw
2. **Cleaned tables:** worldbank_clean, pisa_clean
3. **Integrated table:** integrated_data
4. **Enhanced table:** integrated_data_enhanced (with features)
5. **Analysis views:** view_country_summary, view_year_trends, view_complete_cases

## Notes

- All country names standardized across datasets
- PISA years: 2000, 2003, 2006, 2009, 2012, 2015, 2018, 2022
- Missing values preserved (not imputed)
- Primary keys enforce data integrity (no duplicates)
