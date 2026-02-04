## My Major Contributions

### 1. Data sourcing and completion of Notebook 1 (NB01)

**Most significant commits:**
- d7583a9f8e01b62603c197cc415f26ad163c774c – Progress on NB01: collected and structured data from OECD sources
- 4439fc1155f8ff0fc985b7e703fc3275266b453d – First complete draft of NB01 with all core data sources integrated

**What I implemented:**
I worked independently on Notebook 1, which is responsible for the full data collection pipeline of the project. This included identifying relevant official data sources, understanding how education spending and outcome indicators are defined across institutions, and implementing the code to collect and store the data in a consistent format.

In particular, I collected data from both the World Bank and the OECD, ensuring coverage across all countries in our sample wherever possible. I implemented the full workflow in NB01, from raw data retrieval to structured exports that could later be integrated into the SQL database and used in subsequent analysis notebooks.

**Technical decisions:**
- I chose to use API requests for the World Bank data because these datasets are relatively clean, well-documented, and consistently structured across countries and years.
- For OECD data, I decided to rely on official Excel tables rather than the API. While the OECD API is powerful, it requires many parameters to be specified correctly and was not straightforward to implement within our Nuvolos environment. Using Excel tables allowed for more transparent control over variables, coverage, and definitions while remaining fully reproducible.

**Challenges and solutions:**
- Challenge: Identifying the correct official sources and best practices for collecting comparable international data.  
  Solution: I carefully navigated World Bank and OECD documentation and data guides to understand how indicators are constructed and which versions were most appropriate for our analysis.
- Challenge: OECD PISA and education datasets are large and complex, and my initial attempts to collect them via the API were unsuccessful.  
  Solution: I explored OECD PISA documentation and located official Excel tables that contained the required information in a more accessible format.
- Challenge: The OECD Excel files were not mechanically standard (e.g. column names not appearing in the first row, multiple header rows).  
  Solution: I manually inspected the structure of each file and adapted the Python code accordingly so that the tables could be read and parsed correctly.

### 2. Exploratory analysis and polishing of Notebook 3 (NB03)

**Most significant commits:**
- 1d2f0ef16412beb3b95a8a2e8283ae7ee134cf96 – Progress on analysis introduction and exploratory section
- 035f6be459bd6a27fb435fddce958c70b7a45451 – Polished NB03 and cleaned analysis narrative

**What I implemented:**
I worked independently on Section 2 of Notebook 3, which focuses on exploratory data analysis. I performed an initial systematic exploration of the integrated dataset to understand patterns, coverage, and potential limitations before moving to more formal analysis.

In addition, I reviewed and complemented other team members’ analytical work by double-checking results, identifying coding or logical errors, and ensuring consistency across sections. I also revised and polished the text throughout NB03 so that the interpretation of results accurately reflected the methods and data used.

**Technical decisions:**
- Given the size and complexity of the dataset, I chose to query data directly from the SQL database rather than exporting intermediate CSV files. This reduced duplication, ensured consistency across analyses, and made it easier to trace results back to the underlying data.

**Challenges and solutions:**
- Challenge: The SQL database contained multiple tables, making it difficult to determine which one was most appropriate for analysis.  
  Solution: I inspected each table individually and decided to focus on the integrated enhanced table, which contained the most complete and cleaned information.
- Challenge: Writing and understanding complex SQL queries.  
  Solution: I iteratively tested queries, checked outputs step by step, and refined them until I fully understood how the data were being selected and aggregated.
- Challenge: Debugging errors introduced in earlier versions of teammates’ code while polishing the notebook.  
  Solution: I went through each code cell sequentially, checking joins, filters, and assumptions to identify and correct mistakes.

### 3. Extension of the analysis through an additional education spending indicator

**Most significant commits:**
- 213d45b – Collected and integrated an additional OECD education spending indicator

**What I implemented:**
During the analysis, it became clear that relying on a single education spending indicator would be limiting. I therefore independently researched and identified an additional OECD education spending indicator that could meaningfully complement our existing measures. I assessed several candidate indicators and selected the one with the best country and time coverage, then implemented its collection and integration into the project.

**Technical decisions:**
- Although the OECD API was an option, I decided to use an OECD-generated table downloaded directly from the website, as the API required multiple parameters and did not work reliably in our environment. This approach allowed me to extract exactly the information needed while maintaining transparency and reproducibility.

**Challenges and solutions:**
- Challenge: Many potential indicators suffered from extensive missing data.  
  Solution: I manually checked coverage across countries and years to identify the most suitable indicator.
- Challenge: The selected OECD table was not straightforward to extract programmatically.  
  Solution: I carefully inspected the table structure on the OECD website and adapted the data extraction process accordingly.

### 4. Website implementation support and methodology writing

I also contributed to the final website implementation by checking that all figures, descriptions, and results accurately mirrored the analysis conducted in the notebooks. In addition, I wrote the methodology section, ensuring that it was consistent with the actual data collection, processing, and analytical steps carried out in the project.

## Learning Integration

My learning from DS105A influenced my contribution to the final project along two main dimensions. The first was technical. The course gave me the tools to code confidently and to implement operations that would previously have been inaccessible to me. While working on the project, I frequently revisited lecture materials and lab notebooks to support my implementation, in particular the **Week 08 lecture demo notebook** for writing and refining SQL queries, and the **Week 05 lecture on data transformation and visualisation** for guidance on structuring clean transformations and readable plotting code. Rather than relying on guesswork, I used these materials to check that my code followed best practices introduced in the course and that each step of the data pipeline was transparent and reproducible.

The second dimension was more conceptual and concerned how I approach complexity and interpretation. Before starting DS105A, I had no coding experience and often felt inclined to attempt complex operations without fully understanding them. Throughout the course, and especially through feedback on the mini projects, I learned the importance of doing simpler things well and being able to clearly explain every step. This directly shaped my behaviour in the final project. For example, feedback in **Mini Project 2** noted that ***“the plot title for the second insight is more descriptive than narrative,”*** which led me to systematically rewrite all figure titles so they conveyed insights rather than descriptions. Another comment warned to ***“be careful when drawing conclusions about structural transport inefficiencies,”*** Although this comment was context-specific, it influenced how I framed conclusions in the final project: I was careful to avoid overstating causal claims and consistently acknowledged the limits of what could be inferred from the data. Finally, feedback noting that students who achieved a high score ***“did their own research on the literature and incorporated it into their project”*** motivated me to conduct independent academic research when extending our analysis with an additional education spending indicator. This helped ensure that the indicator choice was not only feasible from a data perspective, but also grounded in relevant academic and policy discussions.
