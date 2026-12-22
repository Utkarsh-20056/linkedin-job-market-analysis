<img width="1283" height="634" alt="image" src="https://github.com/user-attachments/assets/d4724f1d-8b42-481b-975f-172c701da0c2" /># 📊 LinkedIn Job Market Analysis Dashboard (Power BI)

An end-to-end, interactive **Power BI** dashboard analyzing **124,000+ LinkedIn job postings** across **24,500+ companies**. Built on a multi-table Star Schema data model, this report delivers executive-level insights into hiring volume, geographic demand, experience-level trends, and compensation benchmarks through an app-like navigation interface.

---

## 📸 Dashboard Preview

### 1. Job Market Overview (Home)
![Home Dashboard](dashboard/Home_Dashboard.png)

### 2. Compensation & Salary Analysis
![Salary Charts](dashboard/salary_dashboard.png)

---

## 🎯 Project Objectives
- Analyze global and regional hiring volume across countries, cities, and top hiring companies.
- Track job posting trends over time and evaluate applicant engagement (`Total Views`, `Total Applications`, and `Application Rate %`).
- Benchmark compensation across job titles, locations, companies, work types, and experience levels using cleaned, outlier-free salary data.
- Deliver a clean, app-style user experience with persistent slicers, active-tab bookmark navigation, and one-click filter resets.

---

## 🛠️ Tech Stack & Tools
- **BI & Visualization:** Microsoft Power BI Desktop
- **Data Transformation:** Power Query (M)
- **Analytics & Modeling:** DAX, Star Schema Data Modeling
- **Data Source:** SQL / Kaggle LinkedIn Job Postings Dataset (`ArshKA/LinkedIn-Job-Scraper`)

---

## 🗂️ Data Model & Engineering
The dataset is structured as a **Star Schema** centered around the `postings` fact table, connected to supporting dimension and detail tables (`companies`, `salaries`, `industries`, `job_industries`, `benefits`, `employee_counts`).

### Key Data Cleaning & Transformation Steps
- **Outlier Sanitization (Power Query):** Extreme salary anomalies (such as hourly rates mistakenly multiplied into multi-million-dollar figures) were filtered out by constraining `normalized_salary` to a realistic `$15,000 – $500,000` range, converting out-of-range values to `null` so non-salary job counts remain intact.
- **Date Normalization:** Converted raw Unix epoch timestamps into standard date fields (`listed_date`) to enable time-series trend analysis.
- **Relationship & Filter Propagation:** Configured Star Schema relationships with bidirectional cross-filtering (`Both`) on bridge tables to ensure accurate filtering across multi-table visuals.
- **Dedicated Measures Table:** Centralized all core KPIs (`Total Jobs`, `Total Companies`, `Total Views`, `Total Applications`, `Average Salary`, `Median Salary`, `Highest Salary`, and `Application Rate %`) inside a dedicated `_Measures` table.

---

## 📈 Dashboard Features & Pages

### 1. Home (Job Market Overview)
- **KPI Summary Strip:** `124K` Total Jobs | `24.5K` Total Companies | `2M` Total Views | `247K` Total Applications | `$96K` Average Salary | `14%` Application Rate.
- **Geographic Breakdown:** `Job Postings by Country` and `Total Jobs by Location` (Top 10).
- **Time-Series Analysis:** `Job Postings Trend Over Time` line chart tracking daily/weekly posting spikes.
- **Workforce Mix:** `Job Postings by Experience Level`, `Total Jobs by Company` (Top 10), and `Job Postings by Work Type` donut chart.

### 2. Salary Charts (Compensation Analysis)
- **Salary KPIs:** `$83K` Median Salary | `$96K` Average Salary | `$500K` Highest Salary (capped).
- **Top-Paying Benchmarks:** `Top 10 Highest-Paying Job Titles`, `Top 10 Highest-Paying Locations`, and `Top 10 Highest-Paying Companies`.
- **Compensation Breakdown:** `Average Salary by Work Type` and `Average Salary by Experience Level`.

### 3. Interactive App-Style Navigation
- **Persistent Sidebar Slicers:** Filter both views dynamically by **Work Type**, **Experience Level**, and **Medium of Work**.
- **Bookmark Navigation:** Seamless switching between **Home** and **Salary Charts** with active-button visual states.
- **Reset Filters Button:** One-click bookmark action that clears all active slicers without leaving the current tab.

---

## 💡 Key Insights
- **Market Concentration:** The **United States** accounts for the overwhelming majority of postings (**110K** out of 124K jobs), led by major hubs such as New York, Chicago, and Houston.
- **Work Type Dominance:** **Full-time** roles represent roughly **80%** of all job postings, followed by Contract and Part-time opportunities.
- **Experience Demand:** **Mid-Senior level** (`41K`) and **Entry level** (`37K`) roles drive the bulk of hiring volume.
- **Compensation Hierarchy:** Average pay scales predictably with seniority—from **Internship (`$53K`)** and **Entry level (`$65K`)** up to **Director (`$171K`)** and **Executive (`$197K`)** roles. **Contract roles (`$103K`)** slightly edge out **Full-time (`$98K`)** in average annualized pay.

---

## 📁 Repository Structure
```text
├── LinkedIn_Job_Analysis.pbix      # Power BI Desktop report file
├── screenshots/
│   ├── home_dashboard.png          # Home tab preview
│   └── salary_dashboard.png        # Salary Charts tab preview
└── README.md                       # Project documentation
