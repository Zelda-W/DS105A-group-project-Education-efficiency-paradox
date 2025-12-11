<!-- index.md for GitHub Pages -->

<div align="center">

# DS105A Group Project – <br>**The Outliers**

---

### Research Question

## 🧠 Do countries that spend more on education achieve higher student performance?

<br>

_Group members: Nina, Aleksandra, Basia, Zelda_  
_LSE – DS105A Data for Data Science_

</div>

---

## 1. 🎯 Statement of Curiosity-Driven Exploratory Question(s)

### Why Education?

- We wanted a topic that **resonates with our lived experience** as students.
- Education policy is a **recurring theme** in our courses and has **shaped our own trajectories**.
- Looking at education allows us to connect **personal intuition** with **data-driven evidence**.

### Why PISA?

- PISA is the **most widely used international benchmark** for student performance.
- It is regularly used by **policymakers, journalists, and researchers** to compare education systems.
- This makes it a **natural choice** for studying cross-country differences in educational outcomes.

---

### Our Questions

**Primary question**

> **Does higher education spending translate to better educational performance?**

**Secondary exploratory questions**

- Are there **diminishing returns** to education spending?  
  (Does the relationship plateau beyond some level of spending?)
- Which subject areas – **math, reading, science** – show the **strongest correlation** with spending?
- **Who are the outliers?**  
  (High spending / low performance, or low spending / high performance.)
- Does the spending–performance relationship differ between **OECD and non-OECD** countries?

---

## 2. 📊 Presentation and Justification of Data Sources

### World Bank – Education Expenditure

- We use **three World Bank indicators** of education spending:  
  1. Education spending as a **% of GDP**  
  2. Education spending as a **% of total government expenditure**  
  3. Government expenditure per secondary student **(% of GDP per capita)**  

- Underlying data are collected by **UNESCO’s Institute for Statistics** through national government surveys.

- We access them via the **World Bank API**, which republishes the same data in a **clean and well-documented** way.

- This gives us **yearly, comparable data** for many countries and makes our workflow **transparent and reproducible**.

---

### OECD – PISA Student Performance

- We use **PISA 2022** country-level mean scores in:
  - **Mathematics**
  - **Reading**
  - **Science**

- PISA is the OECD’s Programme for International Student Assessment.  
  It tests **15-year-olds’ ability to use** their skills to solve real-world problems.

- It runs every **three years** and has grown from **32 countries in 2000** to **81 in 2022** (OECD and non-OECD).

- We collect these scores from the OECD’s official **PISA results tables** (Excel format), which provide **country-level mean performance** in mathematics, reading, and science.


---

### Why These Two Sources?

- **World Bank** → how much countries **invest in education**.  
- **PISA** → how well students **perform**.

> Together, they allow us to explore whether **higher public spending on education** is associated with **better student performance**, using **official and internationally comparable data**.



---

## 3. 🛠️ Technical Implementation Plan


---


## 4. 🧯 Backup Plans and Risk Mitigation


---


## 5. 👥 Work Distribution Strategy

We organise the project into **three phases**.

### Phase 1 – Collection

- **Basia** – World Bank data collection (API notebook for expenditure indicators).
- **Zelda** – PISA data processing (download, clean, reshape tables / API if feasible).
- **Aleksandra** – Country code mapping and consistency checks (once sample data are available).
- **Nina** – Literature scan and early ideas for visualisations and narrative.

---

### Phase 2 – Transformation

- **Aleksandra** – Integration notebook that **merges the datasets**.
- **Basia & Zelda** – Review merged data, **handle missing values**, check for anomalies.
- **Nina** – Preliminary **exploratory data analysis (EDA)** on the cleaned dataset.

---

### Phase 3 – Evaluation & Communication

- **Aleksandra & Nina** – Main **analysis and visualisations** (scatter plots, regressions, outlier exploration).
- **Zelda & Basia** – **Quality checks**, documentation, and backup data pulls if needed.
- **Everyone** – Interpretation of results, **refining the narrative**, and preparing the final presentation.

