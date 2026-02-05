## My Major Contributions:

### 1. Notebook 02: Complete Data Transformation PipelineRole: Sole developer of NB02, transforming raw data from NB01 into analysis-ready databaseKey Deliverables:

my commits: 
fdaf06447532674cf7986c8729f70a4e1f2548c0


SQLite database with 15 tables documenting full data lineage (raw → clean → integrated → enhanced)
Three data sources integrated: World Bank (35 countries, 805 records), PISA (33 countries, 264 records), OECD expenditure (29 countries, 578 records)
Feature engineering: Created 6 analytical variables (average_pisa_score, spending_category, spending/score changes, spending_efficiency)
Multiple export formats: CSV (for R/Excel), JSON (for web visualizations), documented SQLite (for analysis)

**Challenges Addressed:**

Challenge 1: Country Name Standardization

Problem: PISA uses "Korea", World Bank uses "Korea, Rep.", OECD uses "Czechia" vs "Czech Republic"
Solution: Built country_mapping dimension table using fuzzy matching + manual corrections. Enabled seamless joins across datasets using vectorized merges.

Challenge 2: Missing Data Strategy

Problem: 80% completeness for World Bank, 86% for PISA, 39% for OECD. Imputation would introduce bias.
Solution: Documented but preserved all missingness. Created separate view_complete_cases for regression analysis (161 records) while keeping full dataset (264 records) for exploratory work.

Challenge 3: Integrating Partial OECD Data

Problem: OECD per-student expenditure only available 2012-2022 for 29 countries (Brazil, Indonesia, Romania, Thailand missing)
Solution: Used LEFT JOIN to preserve all World Bank+PISA records while adding OECD where available. Created has_oecd_data flag and calculated spending_efficiency metric for subset analyses.

Challenge 4: Temporal Alignment

Problem: World Bank has 23 years (2000-2022), PISA has 8 cycles, OECD has 11 years
Solution: Filtered World Bank to PISA years using vectorized .isin(), reducing 805→280 records. Documented coverage differences in data lineage section.


**Technical decisions**


Decision 1: SQLite Over CSV-Only Workflow

Rationale: Enables complex queries in NB03, prevents data duplication, enforces schema with PRIMARY KEYS, allows concurrent team access
Impact: Database serves as single source of truth for all subsequent analysis

Decision 2: Vectorized Operations Requirement

Rationale: Course requirement + efficiency with 264-805 record datasets
Implementation: Used .merge(), .groupby().agg(), .pivot_table(), np.select(), pandas .diff() for all transformations

Decision 3: Feature Engineering Choices

average_pisa_score: Simplifies analysis (1 DV vs 3), reduces measurement error
spending_category: Enables non-parametric group comparisons, handles outliers robustly
spending_change/score_change: Gives intuituive understanding of the movements of thos factors
spending_efficiency: Controls for country wealth when using OECD data

Decision 4: Multiple Export Formats

Rationale: Team uses different tools, since we were developing our peroject and trying to add new imporvements as we wnet along I though it might be smart to have a few different formats
Implementation: CSV for universal access, JSON for website visualizations, SQLite for complex queries
Impact: Enabled parallel work streams (analysis + web development simultaneously)

### 2. Complementing NB03 Analysis: I reviewed and significantly improved Sections 1-8 of the data analysis notebook, ensuring statistical rigor, logical flow, and compelling narrative presentation.

my most important commits: 

a1950794b1a56e2b56fadc2b4960a1f3bd11722e
4fbb70e072bf48709dc4a6cc614b70acf85092bc

Section 1-2: Strengthened exploratory analysis foundations

Added quantitative within-category variation analysis (Section 1): Calculated coefficient of variation showing low-spending countries have highest variance (CV=0.10 vs 0.07 for high spenders)
Improved 2012 cross-section interpretation: Added variance table quantifying the 156-point range within low-spending category
Enhanced Brazil case study narrative: Reframed from simple correlation reporting to substantive interpretation of divergent temporal dynamics
Added temporal consistency verification: Checked if distribution patterns hold across all PISA waves, not just pooled data

Section 4: Discovered and analyzed joint decline pattern

Identified critical misinterpretation: Recognized need to verify what "positive correlations" actually represent
Built direction-of-change analysis: Coded verification showing 14 of 15 positive correlations (93%) = joint decline, not improvement
Completely rewrote insights: Transformed from "positive correlations show spending works" to "positive correlations reveal synchronized fiscal retrenchment and performance erosion"
Added historical context: Framed 2012-2022 as post-austerity 

Section 5: Elevated buried finding to primary insight

Recognized r=0.08 is THE key finding: Spending changes had zero correlation with performance changes over decade
Restructured insights paragraph: Moved spending correlation from buried mention to opening statement
Added 21-country sample size context: Clarified which countries had complete spending data vs performance-only
Strengthened connection to efficiency paradox: Explained why r≈0 validates that efficiency matters more than spending levels

Section 7: Enhanced efficiency analysis rigor

Added R² prominence throughout: C
Improved residual scatter visualization: Added color-coding by efficiency category, vertical deviation lines for extremes, clearer legend
Developed ranking tables: Created sortable top/bottom performers lists supplementing maps
Added Brazil data limitation discussion: Prominent acknowledgment that developing countries excluded from USD analysis prevents cross-income comparison


Section 8: Transformed threshold analysis from suggestive to rigorous

Identified n=6 statistical weakness: Recognized initial approach lacked power, needed validation
Implemented Chow test: Added formal structural break testing (F(2,22)=8.15, p=0.002) proving threshold is significant
Developed four-threshold comparison framework: Tested $8k, $10k, $12k, $14k systematically showing pattern consistency
Resolved $8.5k vs $12k vs $14k dilemma: Created transition zone interpretation balancing RSS minimization ($8.5k optimal) with interpretability ($12k adequate n, r=0.94 significant)
Added methodological transparency section: Documented why $12k chosen (strongest r_below, adequate n) despite $14k having larger Δr
Strengthened literature connection: Aligned finding with OECD 2012, Hanushek & Woessmann research


**Challenges Addressed:**
Challenge: Small sample sizes

Solution: Implemented statistical tests, improved interpretations that account for the small sample sizes

Challenge: Interpreting positive correlations

Solution: Built direction-of-change analysis revealing 93% = joint decline, completely reframed Section 4 interpretation

Challenge: Missing developing country data

Solution: Restricted claims to OECD contexts explicitly, flagged as major limitation, avoided unwarranted generalizations

Challenge: Choosing between $8.5k (optimal RSS) and $12k (interpretable)

Solution: Reported both transparently, justified $12k choice (strongest r_below + adequate n), framed as transition zone

Challenge: Weak statistics for case studies

Solution: Removed r-value emphasis, shifted to visual/descriptive analysis, focused on heterogeneity as finding


**Technical decisions**
Here majority of code was created by my teammates so technical decisions only were regarding adding some additional code to strengthen our points or polishing the xisting code:

Decision 1: Threshold selection ($12k over $8.5k optimal)

Chose $12,000/student threshold over RSS-optimal $8,500 because n=6 provides minimum interpretable sample (r=0.94, p=0.005 significant) versus n=3 which cannot yield significant correlations (r=0.96, p=0.183), prioritizing defensible claims over marginal statistical fit improvement.

Decision 2: Dual-metric efficiency validation
Implemented efficiency analysis using BOTH % GDP and USD/student metrics to prove rankings are consistent

Decision 3: Remove correlations from small-n case studies
Eliminated r-values from three-country temporal analysis (Section 3) because n=4 observations cannot yield statistically significant correlations, shifting instead to qualitative pattern description ("inverse movement," "joint decline") to maintain intellectual honesty.

Decision 4: Chow test implementation for validation
Added formal Chow test to validate threshold represents statistically significant structural break, transforming exploratory finding into rigorously tested result with quantified model improvement (R² +11.8 ppt, RSS -42.6%).

Decision 5: Joint decline verification analysis
Built direction-of-change decomposition to verify what "positive correlations" actually represent, discovering 14 of 15 cases were synchronized spending cuts and performance drops, fundamentally reframing Section 4 interpretation from "varied patterns" to "global fiscal retrenchment.


### 3. Website visualizations

commit:bc86ba914ae2f5698a596b0e22061ba068f2c03c

Creating the website with claude. Making sure the visualizations are accurate (it took multiple attempts at prompting and perfecting) Learned a lot about prompting particularly when to leave claude some room for interpretation and where to be super precise. A big learning curve but enjoyed figuring it out. Also learned a lot on how to select data for the flow of the website to remain intact.


**Challenges Addressed:**

Claude was creating mismatched visualizations when i was asking it to make small changes it would disrupt the whole project.

## Learning Integration:

My contribution to this project would not have been possible without DS105. The course equipped me with essential technical skills—Python operations, GitHub, and group coordination—that formed the foundation of my work. Beyond these tools, I developed critical thinking skills for managing incomplete datasets, learning to make strategic design decisions and compelling arguments even when data had limitations.

In this project specifically, missing data necessitated narrowing our country selection and time scope, while certain analyses relied on smaller samples with more complete information. My experience from miniproject 2 proved particularly valuable: working with SQLite deepened my database skills, and the feedback I received on my composite connectivity score prompted me to think more carefully about feature engineering. This led me to consider which features beyond simple correlations between spending and PISA scores might yield meaningful insights.

DS105 also sharpened my data visualization skills, which proved essential when refining notebook 03. I learned to select appropriate graph types that are both narratively compelling and accessible to audiences. I think suprisingly working with claude throughout the course has also sharpened my prompting skilld which helped in this assignment.

Finally, the methodological components in recent weeks—and especially Jon's feedback during our online session—gave me confidence in making justified analytical decisions. His encouragement to trust my intuition when my reasoning is well-explained was particularly helpful during the threshold analysis. Working with small samples can make such decisions feel daunting, but understanding that rigorous explanation matters more than having a "perfect" answer empowered me to move forward thoughtfully.


