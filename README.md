<div align="center">

# 🎬 Netflix Movies & TV Shows — Content Analysis

### End-to-End Analysis using **Python · SQL · Excel · Power BI**

*Turning a messy 8,800-title catalog into a clear content-strategy story.*

[![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![SQL](https://img.shields.io/badge/SQL-Analysis-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)](#-sql-analysis)
[![Excel](https://img.shields.io/badge/Excel-Dashboard-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](#-excel-dashboard)
[![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](#-power-bi-dashboard)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](#-license)

<img src="https://img.shields.io/badge/Status-Completed-success?style=flat-square" />
<img src="https://img.shields.io/badge/Dataset-Kaggle_Netflix_Shows-E50914?style=flat-square" />
<img src="https://img.shields.io/badge/Titles_Analyzed-8%2C807-informational?style=flat-square" />
<img src="https://img.shields.io/badge/Mature_Rated_Share-61%25-critical?style=flat-square" />

</div>

<br>

> **TL;DR** — Netflix's catalog is **70% Movies, dominated by Dramas & Comedies, skewed toward mature audiences, and led by the US and India**. Acquisition exploded between 2015–2019 then cooled off. This project traces that story from raw CSV → Python cleaning → SQL queries → Excel & Power BI dashboards, and turns it into concrete content-strategy recommendations.

<br>

## 📌 Table of Contents

- [Overview](#-overview)
- [Key Results at a Glance](#-key-results-at-a-glance)
- [Tech Stack](#-tech-stack)
- [Project Workflow](#-project-workflow)
- [Dataset](#-dataset)
- [Python — Data Cleaning & EDA](#-python--data-cleaning--eda)
- [SQL Analysis](#-sql-analysis)
- [Excel Dashboard](#-excel-dashboard)
- [Power BI Dashboard](#-power-bi-dashboard)
- [Key Insights](#-key-insights)
- [Recommendations](#-recommendations)
- [Challenges](#-challenges)
- [Repository Structure](#-repository-structure)
- [How to Reproduce](#-how-to-reproduce)
- [Future Enhancements](#-future-enhancements)
- [Author](#-author)
- [License](#-license)

<br>

## 🧭 Overview

Netflix's library spans **Movies and TV Shows** across nearly 750 countries of origin and 36 genres — but that scale makes it hard to intuitively answer basic strategy questions. This project builds a complete, cross-validated analytics pipeline to answer one question:

> **What does the Netflix catalog actually look like — and where should content strategy focus next?**

| | |
|---|---|
| 🎯 **Goal** | Understand content-type balance, genre & rating mix, country contribution, and acquisition trends, then convert findings into content-strategy actions |
| 🗃️ **Source** | [Kaggle — Netflix Movies and TV Shows](https://www.kaggle.com/datasets/shivamb/netflix-shows) by Shivam Bansal |
| 🔬 **Method** | Python (clean + EDA) → SQL (query) → Excel (KPI dashboard) → Power BI (5-page executive dashboard) |
| 📦 **Deliverables** | Cleaned dataset, EDA notebook, SQL query bank, `.xlsx` dashboard, `.pbix` dashboard, full written report |

<br>

## ⚡ Key Results at a Glance

<div align="center">

| 🎬 Total Titles | 🎞️ Movies | 📺 TV Shows | 🌍 Countries | 🏷️ Genres |
|:---:|:---:|:---:|:---:|:---:|
| **8,807** | **6,131 (69.6%)** | **2,676 (30.4%)** | **749** | **36** |

| ⏱️ Avg. Movie Duration | 🔞 TV-MA + TV-14 Share | 📈 Peak Add Year | 🎥 Longest Movie | 🕳️ Missing Director |
|:---:|:---:|:---:|:---:|:---:|
| **99.17 min** | **~61%** | **2019 (≈2,000 titles)** | **Black Mirror — 312 min** | **≈30%** |

</div>

<br>

## 🛠 Tech Stack

<div align="center">

![Python](https://img.shields.io/badge/-Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/-Pandas-150458?style=flat-square&logo=pandas&logoColor=white)
![Matplotlib](https://img.shields.io/badge/-Matplotlib-11557C?style=flat-square)
![Seaborn](https://img.shields.io/badge/-Seaborn-4C72B0?style=flat-square)
![Plotly](https://img.shields.io/badge/-Plotly-3F4F75?style=flat-square&logo=plotly&logoColor=white)
![SQL](https://img.shields.io/badge/-SQL-4479A1?style=flat-square&logo=postgresql&logoColor=white)
![Excel](https://img.shields.io/badge/-Microsoft_Excel-217346?style=flat-square&logo=microsoftexcel&logoColor=white)
![Power BI](https://img.shields.io/badge/-Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black)

</div>

<br>

## 🔄 Project Workflow

```mermaid
flowchart LR
    A[📂 Raw CSV<br/>Kaggle Netflix Shows] --> B[🐍 Python<br/>Clean + EDA]
    B --> C[🗄️ SQL<br/>Business Queries]
    C --> D[📊 Excel<br/>KPI Dashboard]
    C --> E[⚡ Power BI<br/>5-Page Dashboard]
    D --> F[💡 Insights &<br/>Recommendations]
    E --> F
```

Each stage **cross-validates** the last — the genre, country, and rating patterns found in Python's EDA reappear in SQL aggregates, and both are visualized consistently across Excel and Power BI, giving high confidence in the final recommendations.

<br>

## 🗃 Dataset

<details>
<summary><b>Click to expand dataset schema</b></summary>
<br>

| Field | Type | Description |
|---|---|---|
| `show_id`, `type`, `title` | Text / Categorical | Unique ID, Movie or TV Show, title name |
| `director`, `cast` | Text | Director & cast (both frequently missing) |
| `country`, `Primary_Country` *(engineered)* | Categorical | Country of production; first listed country |
| `date_added`, `Added_Year` *(engineered)* | Date / Numeric | When the title was added to Netflix |
| `release_year` | Numeric | Original release year |
| `rating` | Categorical | TV-MA, TV-14, PG-13, R, etc. |
| `duration`, `duration_value` *(engineered)* | Text / Numeric | Minutes for movies, seasons for TV shows |
| `listed_in`, `Primary_Genre` *(engineered)* | Categorical | Comma-separated genres; first listed genre |
| `description` | Text | Short synopsis |

**8,807** titles · **749** countries of origin · **36** genres · multi-decade release span (1925–2021).

</details>

<br>

## 🐍 Python — Data Cleaning & EDA

**Cleaning steps:** handled missing values column-by-column (domain-appropriate defaults, not blanket deletion) → converted `date_added` to datetime → engineered `Added_Year`, `Primary_Country`, `Primary_Genre` → split the mixed-unit `duration` field into `duration_value` + unit → removed duplicates and validated the final structure.

<table>
<tr>
<td width="50%"><img src="Images/Movies vs TV Shows.png" alt="Movies vs TV Shows"/></td>
<td width="50%"><img src="Images/Content Added by Year.png" alt="Content Added by Year"/></td>
</tr>
<tr>
<td width="50%"><img src="Images/Top Genres.png" alt="Top Genres"/></td>
<td width="50%"><img src="Images/Rating.png" alt="Rating Distribution"/></td>
</tr>
</table>

<details>
<summary><b>📊 More EDA charts (distributions, outliers, country mix, heatmaps, missing data)</b></summary>
<br>
<table>
<tr>
<td width="50%"><img src="Images/Release Year Trend.png" alt="Release Year Trend"/></td>
<td width="50%"><img src="Images/Top Countries.png" alt="Top Countries"/></td>
</tr>
<tr>
<td width="50%"><img src="Images/Movie Duration Distribution.png" alt="Movie Duration Distribution"/></td>
<td width="50%"><img src="Images/Movie Duration Box Plot.png" alt="Movie Duration Box Plot"/></td>
</tr>
<tr>
<td width="50%"><img src="Images/Genre vs Rating.png" alt="Genre vs Rating Heatmap"/></td>
<td width="50%"><img src="Images/Country vs Content Type.png" alt="Country vs Content Type"/></td>
</tr>
<tr>
<td width="50%"><img src="Images/Netflix Content by Country.png" alt="Netflix Content by Country Map"/></td>
<td width="50%"><img src="Images/Netflix Genre Distribution.png" alt="Netflix Genre Distribution Treemap"/></td>
</tr>
<tr>
<td width="50%" colspan="2" align="center"><img src="Images/Missing Values by Column.png" alt="Missing Values by Column" width="70%"/></td>
</tr>
</table>
</details>

> 🔑 **Headline finding:** `director` is missing for **~30%** of titles, and `cast`/`country` are each missing for **~9–10%** — while `duration`, `rating`, and `date_added` are almost fully complete. Genre and rating are also strongly correlated: family genres cluster around G/PG/TV-Y, while Dramas & Comedies cluster around TV-14/TV-MA.

<br>

## 🗄 SQL Analysis

The cleaned dataset was loaded into a relational database (`netflix_db`, table `netflix_titles`) so structured, business-style queries could validate the Python findings. Sample query:

```sql
-- Top 10 countries by number of titles
SELECT Primary_Country,
       COUNT(*) AS Total_Titles
FROM netflix_titles
GROUP BY Primary_Country
ORDER BY Total_Titles DESC
LIMIT 10;
```

| Query | Business Question |
|---|---|
| Total Titles by Content Type | What's the Movie vs TV Show split? |
| Top 10 Countries by Number of Titles | Which countries produce the most content? |
| Top 10 Genres by Number of Titles | Which genres dominate the catalog? |
| Yearly Content-Addition Trend | How has acquisition pace changed over time? |
| Average Movie Duration by Genre (Top 5) | Do certain genres run systematically longer or shorter? |
| Content Rating Distribution | What share of the catalog is mature vs family content? |
| Country vs Content Type (Join-Style Aggregate) | Which countries lean Movie-heavy vs TV-heavy? |
| Titles with Missing Director Information | How large is the data-completeness gap? |

*(Full query bank in [`/SQL`](./SQL).)*

<br>

## 📗 Excel Dashboard

PivotTable / PivotChart based KPI dashboard — imported from the cleaned CSV, loaded into the Data Model, and filterable by **Country, Genre, Type, Rating, and Added Year** via synchronized slicers.

<p align="center">
<img src="Images/Excel Dashboard.png" alt="Excel Dashboard" width="850"/>
</p>

**Includes:** KPI cards (Total Titles, Movies, TV Shows, Countries, Genres, Avg. Movie Duration), a Titles-by-Type donut, Top-10-Countries bar chart, Top-10-Genres bar chart, Rating Distribution donut, Content-Added-by-Year area chart, Duration-Distribution bar chart, Top Directors bar chart, and a Titles-by-Type-&-Country stacked bar chart — eight synchronized PivotCharts on one dark, Netflix-themed sheet.

<br>

## ⚡ Power BI Dashboard

A **5-page interactive report**, dark Netflix-branded theme, filterable by **Country, Genre, Rating & Type** via global slicers pinned to every page.

<details open>
<summary><b>1️⃣ Executive Dashboard</b> — top-line KPIs, movie/TV split, top countries, genre & rating mix</summary>
<p align="center"><img src="Images/Power BI Dashboard 1.png" width="850"/></p>
</details>

<details>
<summary><b>2️⃣ Genre Analysis</b> — top genres, genre × rating breakdown, cross-tab table & treemap</summary>
<p align="center"><img src="Images/Power BI Dashboard 2.png" width="850"/></p>
</details>

<details>
<summary><b>3️⃣ Country Analysis</b> — world map, top countries, country vs type, country vs genre bubble chart</summary>
<p align="center"><img src="Images/Power BI Dashboard 3.png" width="850"/></p>
</details>

<details>
<summary><b>4️⃣ Release & Ratings</b> — release-year trend, titles added by year, rating & duration distributions</summary>
<p align="center"><img src="Images/Power BI Dashboard 4.png" width="850"/></p>
</details>

<details>
<summary><b>5️⃣ Business Insights</b> — headline callouts & key findings mapped to recommendations</summary>
<p align="center"><img src="Images/Power BI Dashboard 5.png" width="850"/></p>
</details>

<br>

## 💡 Key Insights

- 🎥 **Movies dominate** — 6,131 titles (≈69.6%) vs. 2,676 TV Shows (≈30.4%).
- 📈 **Acquisition grew exponentially, then leveled off** — from single digits pre-2015 to a peak of ~2,000 titles added in 2019, before easing off in 2020–2021.
- 🎭 **Dramas (1,600) and Comedies (1,210)** are by far the most common genres — together over 30% of the whole catalog.
- 🌍 **United States (~3,200) and India (~1,000)** are the two largest content producers, followed by the UK, Canada, and Japan.
- 🔞 **The catalog skews mature** — TV-MA (36.5%) and TV-14 (24.5%) together make up ~61% of all titles.
- ⏱️ **Average movie runtime is ~99 minutes**, centered between 90–120 min, with outliers stretching past 300 minutes (e.g., *Black Mirror*, 312 min).
- 🌐 **Regional mix varies** — Japan and South Korea skew toward TV Shows; India, Argentina, and China skew toward Movies.
- 🕳️ **Data completeness gaps** — `director` missing for ~30% of titles; `cast` and `country` each missing for ~9–10%.

<br>

## ✅ Recommendations

1. **Keep investing in Dramas & Comedies** — the most consistently popular genres — while growing under-represented categories like Crime TV Shows and Kids' TV.
2. **Gradually grow the TV Show share** (~30% today) since series tend to drive longer-term engagement and retention.
3. **Expand regional production** in under-represented markets (parts of Africa, Southeast Asia, Latin America), using South Korea/Japan (TV) and India (Movies) as scaling templates.
4. **Sustain the mature-audience pipeline** (TV-MA/TV-14) while monitoring family/kids' content to stay competitive for household subscriptions.
5. **Improve metadata completeness** at the source — especially `director` and `cast` — to enable deeper talent-based analysis.
6. **Normalize multi-value fields** (`country`, `listed_in`) into structured reference tables to simplify future relational analysis.
7. **Promote long-duration, high-production-value movies** through curated collections to drive premium/awards-season engagement.
8. **Build "more like this" recommendation clusters** from director/cast metadata once completeness improves.

<br>

## ⚠️ Challenges

- **Missing & inconsistent metadata** — `director` missing in ~30% of records required careful, column-specific imputation rather than blanket deletion.
- **Multi-valued fields** — `country` and `listed_in` often held comma-separated multiple values, requiring engineered `Primary_Country`/`Primary_Genre` fields (with some information loss).
- **Mixed-unit duration field** — `duration` combined minutes (movies) and seasons (TV shows) in one text column, requiring regex-based parsing.
- **Synchronizing four tools** — keeping Python, SQL, Excel, and Power BI numbers consistent required re-using the same cleaned dataset and engineered fields throughout.
- **Dashboard density** — balancing detail vs. clarity on the Genre and Country Analysis pages (4–5 visuals each) took iterative layout work.
- **Outlier handling** — extreme durations (e.g., 312-minute titles) were contextualized rather than removed, since they reflect real content, not data errors.

<br>

## 📁 Repository Structure

```
📦 netflix-content-analysis
├── 📂 Dataset/                     # Raw & cleaned Netflix dataset
├── 📂 Python/                      # Python cleaning + EDA notebooks
├── 📂 SQL/                         # Business-question SQL query bank
├── 📂 Excel/                       # Excel KPI dashboard (.xlsx)
├── 📂 Power BI/                    # Power BI dashboard (.pbix)
├── 📂 Report/                      # Full written report (.docx)
├── 📂 Presentation/                # Detail slides (.pptx)
├── 📂 Images/                      # Charts & dashboard screenshots used in this README
└── 📄 README.md
```

<br>

## 🚀 How to Reproduce

```bash
# 1. Clone the repo
git clone https://github.com/<your-username>/netflix-content-analysis.git
cd netflix-content-analysis

# 2. Run cleaning & EDA
Jupyter notebook Python/Data_Cleaning.ipynb
Jupyter notebook Python/EDA.ipynb
Jupyter notebook Python/Feature_Engineering.ipynb

# 3. Load Netflix_Featured.csv into your SQL database of choice and run queries in /SQL

# 4. Open the dashboards
#    Excel/Netflix_Dashboard.xlsx
#   Power%20BI/Power%20BI%20Dashboard.pbix
```

<br>

## 🔮 Future Enhancements

- 📈 **Viewership/engagement data integration** for deeper, predictive analysis (this project uses catalog metadata only)
- 🧩 **Genre & talent clustering** to power "more like this" recommendation logic
- 🌐 **Geographic gap analysis** — model under-represented regions against subscriber growth potential
- ⚙️ **Automated ETL pipeline** (Python → SQL → Power BI, scheduled refresh)
- 🔍 **Drill-through reporting** to individual title / director / cast level
- 🗂️ **Normalized schema** — move `country` and `listed_in` into proper many-to-many reference tables

<br>

## 👤 Author - Shivam
Data Analytics Program · August 2026

[![GitHub](https://img.shields.io/badge/GitHub-Profile-181717?style=for-the-badge&logo=github)](https://github.com/Shivam31mishra)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/shivam-mishra003/)

<br>

## 📄 License

This project is licensed under the **MIT License** — see [`LICENSE`](./LICENSE.text) for details.

The dataset is sourced from Kaggle's [Netflix Movies and TV Shows](https://www.kaggle.com/datasets/shivamb/netflix-shows) dataset (by Shivam Bansal) and used for educational/portfolio purposes.

<br>

<div align="center">

⭐ **If this project was useful, consider giving it a star!** ⭐

</div>
