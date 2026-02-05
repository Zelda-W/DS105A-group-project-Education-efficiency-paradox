# Personal Reflection - Barbara Spaczynska

## My Major Contributions

**Most significant commits:**

a5170e96798a67422595b7f0319b42301af86fa8
f87add9dfa8e8598ea121613c1f1fb51ad3fc10c
1257ef1ce629c6d084995130b4c917cab46a1988


**What I implemented:**

**NB03 Education Efficiency Analysis (Sections paart of 3, 7,8):**

I was assigned the efficiency analysis component of NB03, positioned after Nina's exploratory work and Zelda's temporal analysis. This meant I needed to thoroughly understand their previous work while contributing something new and different.

My analytical journey evolved through several key realisations:

**Exploratory foundation:** I started by comparing PISA results across spending categories (low, medium, high). The table averages showed small differences between medium and high spenders. I decided to examine dispersion rather than just means and created a distribution analysis - a blue bar chart. This revealed that medium and high-spending countries had very tightly clustered distributions around 500 points, while low-spending countries showed much greater variability. This pattern suggested potential diminishing returns at higher spending levels and became the foundation for my threshold analysis.

**Metric extension:** Based on economics knowledge, I realized analyzing only % GDP spending was limiting. During recessions, if nominal spending stays constant but GDP falls, % GDP appears to rise—hiding actual patterns. I researched alternatives and identified "Expenditure per full-time equivalent student (USD, PPP-adjusted)" as more reliable because it: (a) standardizes by full-time equivalent, (b) adjusts for purchasing power (critical where teacher wages differ), (c) captures absolute resources not just economic priority. I proposed this to my teammate working on NB01, explained the rationale, found how to correctly extract 10-year OECD data, and suggested missing countries might be due to name phrasing (which proved correct).

**Data completeness analysis:** After integrating USD data, I ran completeness checks discovering 33% completeness across all years but 70% in 2022. This forced a decision—I chose 2022 focus because it offered best data availability, enabled direct comparison between % GDP and USD using same countries, and captured post-pandemic reality (as teammate analysis showed pandemic accelerated decline). However, this excluded Brazil, Indonesia, and Thailand from USD analysis—a limitation creating OECD-country bias.

**Metric relationship verification:** Before analyzing efficiency, I verified my concern about % GDP vs USD divergence by plotting their relationship. Correlation r=0.66 confirmed they're related but distinct. Teammate calculated R²=0.31 for both metrics, showing around 70% of performance variance comes from factors other than spending level—validating the efficiency paradox hypothesis.

**Methodological choice—residuals over simple ratios:** I initially planned to calculate "educational outcome per unit spent" (similar to analysis in NB02), but realized this would create misleading interpretations due to diminishing returns—Brazil would appear among most efficient systems despite underperforming throughout our analysis. I chose residual-based analysis instead, which measures performance relative to expectations AT that spending level, avoiding diminishing returns distortion.

**Efficiency analysis implementation:** I implemented residual-based efficiency rankings using both metrics:
- % GDP: 29 countries in 2022, R²=0.32
- USD/student: 26 countries in 2022, R²=0.31
- Created methodology markdown explaining residuals conceptually (fit model → calculate residuals → interpret)
- Added simple scatter+regression line visualization showing countries above/below expected
- Compared rankings between metrics: Latvia, Poland, South Korea efficient in BOTH; Chile, Iceland, Mexico inefficient in BOTH; NO countries flipped
- Consistency validated genuine efficiency differences in resource allocation

**Geographic visualization:** I chose choropleth (heatmap) maps specifically to reveal geographic patterns we might miss in scatter plots alone. Created % GDP and USD efficiency maps with green-red color scale (positive residuals = green = overperformers, negative = red = underperformers). Positioned side-by-side with same color range for direct comparison. Revealed South America/Mexico underperformance pattern. Analyzed spending levels of efficiency categories: overperformers average 4.7% GDP, underperformers 4.2% GDP, showing efficiency varies at ALL spending levels.

**Threshold analysis:** Motivated by OECD 2012 research showing spending threshold, I tested whether our data showed similar pattern. Plotted USD per student vs PISA scores and tried linear model, then logarithmic model, but threshold approach (like 2012 research) fit best. Tested three candidate thresholds ($8k, $10k, $12k) and selected $12k showing r=0.94 below (n=6, p=0.005 significant) vs r=-0.09 above (n=20). My teammate ran Chow test discovering $8.5k RSS-optimal, but after discussion we chose $12k for stronger below-threshold correlation and interpretability, acknowledging this as methodological choice.

**Section restructuring:** Reorganized efficiency analysis flow from scattered placement to: % GDP efficiency → USD efficiency → Compare both metrics → Diminishing returns threshold. This created logical narrative progression for better coherence.

**Website research section:** Read and synthesized 5 academic sources, creating narrative connecting research to analytical decisions. Structured section-by-section showing how each study informed specific choices. Included "what this points to" sections showing future research directions and demonstrating depth of engagement with literature.

**Website quality control:** Performed detailed error-checking of all website content, particularly Claude-generated visualizations. Systematically verified: (a) all data values match NB03 results, (b) color scales represent data accurately, (c) geographic maps include all countries, (d) correlation coefficients exact, (e) sample sizes correct. Corrected multiple mismatches and misleading representations.

**Technical decisions:**

**Decision 1: Proposing USD PPP per student metric addition**

I proposed adding "Expenditure on educational institutions per full-time equivalent student (USD, PPP)" to our teammate working on NB01 because:
- Full-time equivalent standardizes student counts across different enrollment patterns
- PPP adjustment essential for cross-country comparison (teacher wages much lower in some countries, so same dollars buy more education)
- More reliable than % GDP alone, which can rise during recessions even if nominal spending stays flat (GDP falls faster than spending)
- Captures absolute resources available per student, not just economic priority

I researched how to correctly extract this data for the 10-year period from OECD and suggested that missing countries might be due to different name phrasing in OECD vs World Bank data.

**Decision 2: Residual analysis over "outcome per dollar" metric**

I chose residual-based efficiency analysis over simpler "PISA points per dollar spent" metric (which existed in NB02) because:
- Simple ratios distorted by diminishing returns would make low spenders appear most "efficient" mechanically
- Would create contradictory interpretation: Brazil spending little per student would show high points-per-dollar despite underperforming in all other analyses
- Residual approach measures how far countries deviate from expected relationship AT their spending level, controlling for diminishing returns
- Captures genuine efficiency (over/underperformance relative to peers) rather than mechanical calculation artifact

**Decision 3: 2022 cross-sectional focus over pooled data**

After running data completeness analysis, I discovered:
- Across all years (2012-2022): 87 of 264 observations complete (33%)
- In 2022 alone: 23 of 33 countries complete (70%)

I chose 2022-only analysis because:
- More than double the completeness rate
- OECD expenditure data only available for 2022 in our dataset
- Enables direct comparison between % GDP and USD metrics using identical country sample
- Post-pandemic context makes 2022 most relevant (Teammate showed pandemic accelerated decline)
- Cross-sectional approach avoids confounding temporal changes with efficiency differences

Documented this reasoning explicitly in data availability markdown cell with completeness calculations displayed.

Acknowledged limitation: Excludes Brazil, Indonesia, Thailand from USD analysis (no OECD data), creating bias toward high-income OECD countries.

**Decision 4: Dual-metric validation strategy**

I implemented efficiency analysis using BOTH % GDP and USD per student to test whether efficiency rankings are measurement artifacts or genuine differences:

First verified metrics are related but distinct:
- Plotted % GDP vs USD per student scatter
- Correlation r=0.66 (moderate positive but substantial variation)
- Confirms they measure different things (priority vs resources)

Compared rankings:
- NO countries flipped from overperformer to underperformer (or vice versa)

Rationale: If efficiency were measurement noise dependent on how spending is calculated, countries would rank differently. Perfect consistency across metrics validates these are genuine differences in resource allocation effectiveness, not statistical artifacts.

**Decision 5: Choropleth visualization choice**

I selected geographic heatmap visualizations specifically to reveal regional clustering patterns:
- East Asia/Oceania efficiency (Japan, South Korea, Australia, New Zealand)
- South America underperformance (Brazil, Chile, Mexico)
- European heterogeneity (Poland efficient, Iceland inefficient despite similar region)

Rationale: Scatter plots show individual country positions but obscure geographic patterns. Choropleth maps make regional clusters immediately visible. Used intuitive green-red color scale (positive residuals = green = overperform, negative = red = underperform) with same scale across both maps enabling direct side-by-side comparison.

**Decision 6: $12k threshold selection over $8.5k RSS-optimal**

Tested three candidate thresholds systematically:
- $8k: r=0.89 below (n=4), r=-0.02 above (n=22)
- $10k: r=0.89 below (n=4), r=-0.02 above (n=22)
- $12k: r=0.94 below (n=6), r=-0.09 above (n=20)


Aleksandra expanded on my analysis and ran Chow test suggesting $8.5k as RSS-optimal breakpoint. After team discussion, chose $12k instead because:
- Strongest below-threshold correlation (r=0.94 vs r=0.85 at $14k)
- Adequate sample size for statistical significance (n=6 with p=0.005 vs n=3-4 insufficient)
- Balance between statistical power and interpretability
- Chow test still validates structural break at $12k (F(2,22)=8.15, p=0.002)

Documented this as methodological trade-off rather than hiding alternative.

**Decision 7: Removing logarithmic model comparison**

Initially included logarithmic vs linear model comparison showing log fit better (R²=0.44 vs 0.31). After team discussion, removed it because:
- Threshold analysis already demonstrates diminishing returns clearly and intuitively
- Only 13% fit improvement 
- OECD 2012 used threshold approach, not logarithmic (methodological consistency)
- Simplicity improves accessibility without losing insight
- Threshold story is clearer: "money works below $12k, doesn't work above"

**Decision 8: Section reorganization**

Moved diminishing returns analysis from scattered earlier placement to positioned AFTER USD efficiency analysis because:
- Threshold finding applies specifically to USD metric (not % GDP)
- Logical narrative: analyze % GDP → analyze USD → compare both → explain WHY patterns exist (threshold mechanism)
- Creates progressive revelation: pattern → pattern → comparison → explanation

**Challenges and solutions:**

**Challenge 1: Early technical errors with data sources**

**Problem:** Mistakenly used wrong CSV file at beginning of my analysis, getting inconsistent results and confusing outputs.

**Solution:** Switched to querying SQL database directly using `pd.read_sql()` from integrated_data_enhanced table created in NB02. This was more reliable and ensured I used the integrated, cleaned data. Required learning SQL query syntax—I carefully read through NB02 to understand table structure and what columns were available, then wrote queries step by step, testing outputs to verify correctness.

**Challenge 2: Understanding extremely long predecessor notebooks**

**Problem:** NB01 and NB02 were very long with many intermediate steps. Needed to understand what data was available without getting overwhelmed by everything.

**Solution:** Developed strategic reading approach: (a) identified what tables exist in SQL database by running table list query, (b) examined column names and data types, (c) looked at sample rows to understand variable definitions, (d) asked teammates targeted questions about specific variables rather than trying to understand entire pipeline. **Learned to extract what I needed without drowning in details.**

**Challenge 3: Country name mismatches for geographic visualization**

**Problem:** When creating choropleth maps, countries weren't merging correctly due to naming inconsistencies—Czech Republic vs Czechia, United States vs USA in different datasets.

**Solution:** Manually inspected which countries failed to merge by checking `world_merged['country'].notna()`. Created explicit name replacement dictionary before merging:
```python
world['NAME'] = world['NAME'].replace({
    'United States of America': 'United States',
    'Czechia': 'Czech Republic'
})
```
Verified all expected countries appeared in final map. This precise checking ensured no countries were lost due to naming issues.

**Challenge 4: Aligning with previous work while maintaining novelty**

**Problem:** Being assigned last sections of notebook meant building on teammates' analysis (Nina's exploration showing weak spending patterns, Zelda's temporal showing r=0.08) while doing something different and interesting.

**Solution:** Read many academic articles to identify unexplored angles. This led to discovering: (a) efficiency paradox focus (OECD 2012 showed this existed), (b) dual-metric validation approach (test if rankings consistent), (c) threshold analysis (where do returns diminish?). **Research reading became my way to identify what would be both novel and relevant** rather than just extending teammates' approaches mechanically.

**Challenge 5: Deciding between contradictory efficiency metrics**

**Problem:** Initial plan was to calculate "PISA points per dollar spent" (similar to metric in NB02 Section 6.3), but I realized this would make Brazil and Mexico appear highly efficient (low spending yields high points-per-dollar ratio) despite these countries underperforming in all other analyses. This would create contradictory interpretation.

**Solution:** Switched to residual-based analysis which measures performance relative to expectations AT that spending level. Residuals control for diminishing returns by comparing to regression line rather than calculating simple ratios. This avoids mechanical distortion where low spenders automatically look "efficient" in points-per-dollar terms. **Required understanding what the analysis would MEAN, not just how to CODE it.**

**Challenge 6: Making statistical methodology accessible**

**Problem:** Team feedback indicated methodology explanation was unclear—readers didn't understand what residuals measure or how to interpret efficiency rankings.

**Solution:** Created three-part approach: (a) methodology markdown cell explaining residuals step-by-step (fit model → calculate residuals → interpret), (b) simple scatter+regression line visualization showing concept visually (countries above line = overperformers, below = underperformers), (c) interpretation section with concrete example ("If model predicts 480 points for 5% GDP spending but country scores 510, residual = +30 → overperformer"). **Learned technical concepts need both verbal explanation AND visual demonstration.**


**Challenge 7: Threshold selection with small samples**

**Problem:** With n=26 total sample and 4 candidate thresholds, how to rigorously defend choice?

**Solution:** Tested all systematically, documented trade-offs:
- Lower thresholds ($8k, $10k): strong below-threshold correlation but inadequate sample (n=4, cannot reach significance)
- $12k: strongest correlation (r=0.94) with adequate sample (n=6, p=0.005 significant)
- $14k: larger sample (n=10) but weaker correlation (r=0.85)

Chose $12k balancing statistical power and correlation strength. Aleksandra implemented Chow test validation showing F(2,22)=8.15, p=0.002 (highly significant structural break). Reported all thresholds transparently rather than presenting only chosen one, documenting reasoning about trade-offs.


**Challenge 8: Coordinating Git workflow with teammates**

**Problem:** Zelda and I edited NB03 simultaneously, risking merge conflicts and lost work.

**Solution:** Established workflow: (a) `git pull` before starting work session, (b) communicate in WhatsApp when editing same notebook, (c) commit frequently with descriptive messages, (d) resolve conflicts by keeping most recent substantive changes. When conflicts occurred, carefully examined conflict markers and chose appropriate version or combined both changes.

**Challenge 12: Reading and extracting from academic sources**

**Problem:** Academic papers are long and dense. Needed to extract relevant findings efficiently without reading entire 20+ page documents.

**Solution:** Developed targeted reading strategy: (a) read abstract and conclusion first to understand main findings, (b) scan for specific keywords relevant to our analysis (threshold, efficiency, teacher quality, spending), (c) extract key quotes and data points, (d) verify understanding by connecting to our findings. Read 5+ sources but extracted only findings that informed our specific analytical decisions.

**Learning Integration**

The feedback I received on my earlier assignments fundamentally shifted how I approached this project. Previously, my reflections were largely descriptive—explaining what my code did rather than why I made certain decisions. For instance, in my earlier work, I would simply state that I collected data from a particular year without justifying that choice. In this project, I consciously changed this behaviour: when deciding which years to analyse for the PPP-USD spending data, I first documented the data availability constraints, discovering that USD data was only available for 33% of all years in the dataset. This led me to explicitly justify my decision to use the most recent available data and articulate the trade-offs involved. Similarly, I addressed the feedback about removing unnecessary print statements—my previous notebooks were cluttered with JSON responses and long object outputs that made them difficult to read on GitHub. I systematically removed these, keeping only outputs that directly supported my analysis. The feedback on code organisation also prompted me to consolidate shorter code blocks into logical sections rather than leaving fragmented intermediary steps, which improved both readability and my own understanding of the analytical flow.

This project served as an authentic testing ground for concepts learned throughout the course. The threshold decision—why we used 12K rather than alternative values—exemplifies how I applied critical thinking from our methodology discussions: I evaluated multiple thresholds, considered the distribution of the data, and documented my reasoning rather than accepting an arbitrary cutoff. The visualisation choices also reflected course learning about effective data communication. I progressed from simple blue bar charts at the beginning, when the data relationships were still unclear to me, toward regression lines and heatmaps in the final analysis—visualisations that better conveyed the complexity and correlations in the data. Working with the SQL  for the first time was particularly valuable we had discussed in lectures but I had not yet experienced firsthand. The team collaboration aspect verified my ability to integrate individual analytical contributions into a coherent whole, requiring clear communication about data decisions and methodological choices. 