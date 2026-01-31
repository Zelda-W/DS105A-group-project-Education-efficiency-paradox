-- country_completeness
CREATE TABLE "country_completeness" (
"country" TEXT,
  "country_code" TEXT,
  "total_years" INTEGER,
  "spending_available" INTEGER,
  "math_available" INTEGER,
  "reading_available" INTEGER,
  "science_available" INTEGER,
  "spending_rate" REAL,
  "math_rate" REAL,
  "reading_rate" REAL,
  "science_rate" REAL,
  "overall_available" INTEGER,
  "overall_rate" REAL,
  "complete_records" INTEGER,
  "partial_records" INTEGER,
  "recommended_for_analysis" INTEGER
);

-- country_mapping
CREATE TABLE "country_mapping" (
"pisa_name" TEXT,
  "wb_code" TEXT,
  "wb_name" TEXT,
  "standard_name" TEXT
);

-- data_lineage
CREATE TABLE "data_lineage" (
"Stage" TEXT,
  "Notebook" TEXT,
  "Input" TEXT,
  "Output" TEXT,
  "Records" TEXT,
  "Key Actions" TEXT
);

-- integrated_data
CREATE TABLE integrated_data (
        country TEXT,
        country_code TEXT,
        year INTEGER,
        spending_gdp REAL,
        math_score REAL,
        reading_score REAL,
        science_score REAL,
        PRIMARY KEY (country_code, year)
    );

-- integrated_data_enhanced
CREATE TABLE "integrated_data_enhanced" (
"country" TEXT,
  "country_code" TEXT,
  "year" INTEGER,
  "spending_gdp" REAL,
  "math_score" REAL,
  "reading_score" REAL,
  "science_score" REAL,
  "average_pisa_score" REAL,
  "spending_category" TEXT,
  "spending_change" REAL,
  "score_change" REAL,
  "spending_direction" TEXT,
  "score_direction" TEXT,
  "expenditure_usd_ppp_per_student" REAL,
  "expenditure_pct_gdp_per_capita" REAL,
  "spending_efficiency" REAL
);

-- oecd_expenditure_clean
CREATE TABLE "oecd_expenditure_clean" (
"country" TEXT,
  "country_code" TEXT,
  "year" INTEGER,
  "expenditure_pct_gdp_per_capita" REAL,
  "expenditure_usd_ppp_per_student" REAL
);

-- oecd_expenditure_raw
CREATE TABLE oecd_expenditure_raw (
        country TEXT,
        year INTEGER,
        measure TEXT,
        unit_info TEXT,
        value REAL
    );

-- pisa_clean
CREATE TABLE pisa_clean (
        country_code TEXT,
        country_name TEXT,
        year INTEGER,
        math_score REAL,
        reading_score REAL,
        science_score REAL,
        PRIMARY KEY (country_code, year)
    );

-- pisa_raw
CREATE TABLE pisa_raw (
        country_name TEXT,
        year INTEGER,
        math_score REAL,
        reading_score REAL,
        science_score REAL
    );

-- view_complete_cases
CREATE TABLE "view_complete_cases" (
"country" TEXT,
  "country_code" TEXT,
  "year" INTEGER,
  "spending_gdp" REAL,
  "math_score" REAL,
  "reading_score" REAL,
  "science_score" REAL,
  "average_pisa_score" REAL,
  "spending_category" TEXT,
  "spending_change" REAL,
  "score_change" REAL,
  "spending_direction" TEXT,
  "score_direction" TEXT
);

-- view_country_summary
CREATE TABLE "view_country_summary" (
"country" TEXT,
  "country_code" TEXT,
  "total_years" INTEGER,
  "first_year" INTEGER,
  "last_year" INTEGER,
  "avg_spending" REAL,
  "min_spending" REAL,
  "max_spending" REAL,
  "std_spending" REAL,
  "spending_obs" INTEGER,
  "avg_pisa_score" REAL,
  "min_pisa_score" REAL,
  "max_pisa_score" REAL,
  "std_pisa_score" REAL,
  "pisa_obs" INTEGER,
  "avg_math" REAL,
  "avg_reading" REAL,
  "avg_science" REAL,
  "avg_spending_change" REAL,
  "avg_score_change" REAL,
  "spending_range" REAL,
  "score_range" REAL,
  "completeness_rate" REAL
);

-- view_year_trends
CREATE TABLE "view_year_trends" (
"year" INTEGER,
  "n_countries" INTEGER,
  "mean_spending" REAL,
  "median_spending" REAL,
  "std_spending" REAL,
  "min_spending" REAL,
  "max_spending" REAL,
  "spending_obs" INTEGER,
  "mean_pisa_score" REAL,
  "median_pisa_score" REAL,
  "std_pisa_score" REAL,
  "min_pisa_score" REAL,
  "max_pisa_score" REAL,
  "pisa_obs" INTEGER,
  "mean_math" REAL,
  "mean_reading" REAL,
  "mean_science" REAL,
  "mean_spending_change" REAL,
  "mean_score_change" REAL,
  "spending_cv" REAL,
  "score_cv" REAL
);

-- worldbank_clean
CREATE TABLE worldbank_clean (
        country_code TEXT,
        country_name TEXT,
        year INTEGER,
        spending_gdp REAL,
        indicator_id TEXT,
        PRIMARY KEY (country_code, year)
    );

-- worldbank_raw
CREATE TABLE worldbank_raw (
        country_code TEXT,
        country_name TEXT,
        year INTEGER,
        spending_gdp REAL,
        indicator_id TEXT
    );

-- year_completeness
CREATE TABLE "year_completeness" (
"year" INTEGER,
  "total_countries" INTEGER,
  "spending_complete" INTEGER,
  "math_complete" INTEGER,
  "reading_complete" INTEGER,
  "science_complete" INTEGER,
  "min_complete" INTEGER,
  "completeness_rate" REAL
);

