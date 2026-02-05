# My Major Contributions

## 1. One of the Main Developers for Notebook 03

Running exploratory analysis (in Sections 3, 4, 5, 6), aiming to examine spending-performance relationships across countries and over time.

### Most Significant Commits:
* `bb2685535ed782d8b26de79d1e661f07bc2695ac` - Initial NB03 findings: three-country case studies, 20-country correlations, global decline finding
* `f4513a6fb055caa577da2844485ae5f58034c507` - Further exploration: polished visualization, expanded correlation study to 32 countries, added pandemic analysis

### Key Deliverables:
* **Section 3:** Three-country comparative case studies (Finland, Germany, Brazil) with temporal trajectory visualization
* **Section 4:** Within-country correlations across countries (2012-2022) revealing heterogeneity range from r = -0.93 to +0.99
* **Section 5:** Global performance decline analysis discovering 32 of 33 countries (97%) declining, with spending changes showing zero correlation (r = 0.077, p = 0.741)
* **Section 6:** Pandemic impact decomposition, showing -7.1 points pre-pandemic (2012-2018) vs -9.6 points during pandemic (2018-2022)—a 35% acceleration

### Technical Decisions:

**1. Choice of Time Window**

We limited our main analysis to the time period 2012 to 2022, based on the 87.1% data availability during this period.

**2. Dual Visualization Strategy (Sections 5 & 6)**

Created paired visualizations showing the same finding from different angles. Combining bar charts and scatter plots in each section provides both comprehensive and focused perspectives.

**3. Expanding Sample from 20 to 32 Countries (Section 4)**

I initially did 20-country analysis as it had more completeness. But later we decided that countries that participated in 2012, 2018, 2022 but skipped 2015 could still yield valid correlation coefficients. Including them would improve our understanding of global heterogeneity and improve the consistency of our analysis.

### Challenges and Solutions:

**Challenge 1: Strategic Country Selection**

In the three-country comparative case studies, my initial choice of countries had the most complete data, but showed similar performance trajectories and lacked representativeness. This felt narratively repetitive.

**Solution:** Swapped to more strategic country selection (Finland, Brazil, Germany), which created narrative continuity building on the previous detailed Brazil case study in Section 2, added geographic diversity, and provided developing country context.

**Challenge 2: Interpreting Lack of Correlation—How to Progress the Analysis**

Section 4 revealed that within-country correlations ranged from -0.93 to +0.99 across countries, with no concentration around any particular pattern.

**Solution:** Investigated absolute performance change over time, which led to the striking finding that most countries declined (only Sweden as an exception). This transformed the "no correlation" finding from a null result into a substantive discovery that set up our efficiency paradox argument: if spending doesn't matter, efficiency must.

---

## 2. Website Development

Created the complete first version of the project website, translating NB03 analysis into an accessible web presentation.

### Challenges:

This was an especially time-consuming and challenging, but at the same time rewarding, part for me to do, as I had never built a website from scratch before. I worked iteratively with Claude, starting with basic structure and progressively adding complexity. Later on, my teammates helped to improve it to a more streamlined version.

---

## Learning Integration

DS105 transformed how I understand data science. While I had C++ coding experience before this course, I had never tackled a real-world analytical project from start to finish—from collecting data to generating insights to presenting findings. This project taught me that data science is far more than technical implementation; it's about turning raw information into meaningful stories that answer substantive questions.

The course gave me confidence to handle the complete data science pipeline independently. I progressed from basic pandas operations to working with SQLite and creating matplotlib visualizations.

Moreover, what I learned most from this course is not limited to coding skills. In the feedback on my previous miniprojects, my strength was always on technical implementation and methodology design, and I was particularly weak on completeness and attention to detail. I would forget to push the `processed_data/` folder to GitHub, leave TODO markers in README files, or miss data quality issues that should have been caught during validation. Sometimes my analytical write-ups were technically sound but lacked streamlined insights. Doing these projects helped me improve these weaknesses to create more complete and well-documented work.
