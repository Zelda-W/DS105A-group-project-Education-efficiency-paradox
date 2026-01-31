# Data Summary Report
## DS105 Group Project - The Outliers
**Generated:** 2026-01-31 18:41:25

---

## 1. Final Country Count

**Total countries in analysis:** 33

**Countries included:**

| Column 1 | Column 2 |
|----------|----------|
| Australia | Italy |
| Austria | Japan |
| Belgium | Latvia |
| Brazil | Mexico |
| Canada | Netherlands |
| Chile | New Zealand |
| Czech Republic | Norway |
| Denmark | Poland |
| Finland | Portugal |
| France | Romania |
| Germany | South Korea |
| Greece | Spain |
| Hungary | Sweden |
| Iceland | Switzerland |
| Indonesia | Thailand |
| Ireland | United Kingdom |

---

## 2. Year Coverage

**Time period:** 2000-2022

**PISA cycles:** 8

**Assessment years:** 2000, 2003, 2006, 2009, 2012, 2015, 2018, 2022

**Total country-year observations:** 264

**Complete cases (no missing values):** 161 (61.0%)

---

## 3. Missing Data Summary by Variable

| Variable | Total Records | Non-Null | Missing | Missing % |
|----------|--------------|----------|---------|----------|
| spending_gdp | 264 | 213 | 51 | 19.32% |
| math_score | 264 | 226 | 38 | 14.39% |
| reading_score | 264 | 252 | 12 | 4.55% |
| science_score | 264 | 196 | 68 | 25.76% |
| average_pisa_score | 264 | 253 | 11 | 4.17% |

**Key findings:**
- Most complete variable: average_pisa_score (4.17% missing)
- Least complete variable: science_score (25.76% missing)
- Overall data completeness: 86.4%

---

## 4. Key Statistics

### Education Spending (% of GDP)

| Statistic | Value |
|-----------|-------|
| Count | 213 |
| Mean | 5.06% |
| Median | 4.93% |
| Std Dev | 1.29% |
| Min | 0.86% |
| Max | 8.41% |
| Range | 7.55% |

### PISA Scores

| Subject | Mean | Median | Std Dev | Min | Max | Range |
|---------|------|--------|---------|-----|-----|-------|
| **Average** | 485.4 | 495.6 | 38.8 | 369.0 | 552.8 | 183.8 |
| Math | 482.5 | 492.7 | 43.1 | 356.0 | 553.8 | 197.8 |
| Reading | 484.2 | 492.6 | 37.0 | 358.6 | 556.0 | 197.5 |
| Science | 487.0 | 496.3 | 38.6 | 381.9 | 563.3 | 181.4 |

---

## 5. Outlier Candidates

### 5.1 High Spending Outliers (Z-score > 2)

| Country | Year | Spending (%) | Z-score |
|---------|------|-------------|----------|
| Denmark | 2009 | 8.41% | 2.56 |
| Denmark | 2003 | 8.11% | 2.33 |
| Denmark | 2000 | 8.09% | 2.31 |
| Denmark | 2006 | 7.72% | 2.02 |
| Sweden | 2018 | 7.70% | 2.01 |
| Indonesia | 2018 | 0.99% | -3.17 |
| Indonesia | 2022 | 0.86% | -3.27 |

### 5.2 Performance Outliers

**Top 5 Performers (by average PISA score):**

| Rank | Country | Avg PISA Score | Avg Spending |
|------|---------|---------------|-------------|
| 1 | South Korea | 531.4 | 4.91% |
| 2 | Finland | 531.3 | 6.40% |
| 3 | Japan | 525.9 | 3.34% |
| 4 | Canada | 523.6 | 4.95% |
| 5 | New Zealand | 514.1 | 5.43% |

**Bottom 5 Performers (by average PISA score):**

| Rank | Country | Avg PISA Score | Avg Spending |
|------|---------|---------------|-------------|
| 1 | Indonesia | 382.8 | 2.60% |
| 2 | Brazil | 394.0 | 5.44% |
| 3 | Mexico | 412.4 | 4.53% |
| 4 | Thailand | 416.8 | 3.89% |
| 5 | Romania | 428.3 | 3.41% |

### 5.3 Efficiency Leaders (High Score / Low Spending)

| Rank | Country | Year | PISA Score | Spending (%) | Efficiency Ratio |
|------|---------|------|-----------|-------------|------------------|
| 1 | Indonesia | 2022 | 369.0 | 0.86% | 427.1 |
| 2 | Indonesia | 2018 | 381.9 | 0.99% | 384.0 |
| 3 | Japan | 2018 | 520.0 | 3.08% | 169.0 |
| 4 | Japan | 2015 | 528.9 | 3.31% | 159.7 |
| 5 | Japan | 2012 | 540.4 | 3.42% | 158.0 |
| 6 | Japan | 2006 | 517.5 | 3.28% | 157.9 |
| 7 | Romania | 2012 | 440.3 | 2.82% | 155.9 |
| 8 | Ireland | 2018 | 504.6 | 3.30% | 152.7 |
| 9 | Japan | 2000 | 522.2 | 3.46% | 150.9 |
| 10 | Thailand | 2022 | 394.0 | 2.61% | 150.8 |

**Note:** Efficiency ratio = PISA Score / Spending (%). Higher values indicate better performance per unit of spending.

---

## 6. Key Insights

1. **Data Coverage:** Analysis includes 33 countries over 8 PISA cycles (2000-2022)

2. **Data Quality:** 86.4% overall completeness, with 161 complete cases

3. **Spending Range:** Education spending ranges from 0.86% to 8.41% of GDP (mean: 5.06%)

4. **Performance Range:** PISA scores range from 369.0 to 552.8 points (mean: 485.4)

5. **Top Performer:** South Korea (avg score: 531.4)

6. **Efficiency Leader:** Indonesia in 2022 (score: 369.0, spending: 0.86%)

---

*This report provides an overview of the cleaned and transformed dataset ready for analysis.*
