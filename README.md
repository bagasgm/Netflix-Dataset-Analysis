# Netflix Dataset Analysis

## 📊 Overview

A comprehensive data analytics project analyzing Netflix's global content catalog to uncover insights into content distribution, audience targeting, and strategic opportunities. This project demonstrates end-to-end data pipeline management from raw data processing to actionable business intelligence.

## 📁 Dataset

- **Source**: Netflix titles catalog
- **Records**: 8,794 content titles (after cleaning)
- **Features**: 16 columns including content type, genres, demographics, and temporal data
- **Key Attributes**: Type (Movie/TV Show), Country, Genre, Release Year, Rating, Duration, Age Groups

## 🛠️ Tools & Technologies

- **Python** (Pandas, SQLAlchemy) - Data cleaning and preprocessing
- **PostgreSQL** - Database management and complex querying
- **Power BI** - Data visualization and dashboard creation
- **Gamma AI** - Presentation creation

## 📋 Project Steps

### 1. Data Preparation & Cleaning (Python)

- Loaded and explored dataset structure with 8,807 initial records
- Handled missing values across multiple columns (Director, Cast, Country, etc.)
- Standardized data formats and resolved data quality issues
- Created comprehensive cleaned dataset of 8,794 complete records

### 2. Feature Engineering

- **Temporal Features**: Extracted month, year, and date components for trend analysis
- **Age Group Classification**: Mapped content ratings to audience segments (Kids, Older Kids, Teens, Adults)
- **Genre Expansion**: Split multi-genre listings for detailed category analysis
- **Duration Standardization**: Converted mixed-format durations to numerical values

### 3. Database Integration

- Established PostgreSQL connection and database 'netflix_dataset'
- Loaded transformed data into 'netflix' table for SQL analysis
- Enabled efficient querying and business intelligence reporting

### 4. SQL Analysis

Performed comprehensive content strategy analysis including:

- Content type distribution across top markets
- Genre popularity and market-specific preferences
- Age group targeting and demographic gaps
- Temporal trends in content releases
- International market opportunities

### 5. Visualization & Reporting

- Built interactive Power BI dashboard with key metrics
- Created comprehensive documentation
- Developed presentation using Gamma

## 📈 Dashboard

![Dashboard Preview](https://github.com/user-attachments/assets/afd9b5eb-7cd5-4825-b149-c6aaa50b3711)

## 📈 Key Results

### Content Distribution

- Movies dominate catalog (69.7% vs 30.3% TV Shows)
- United States leads content production with significant market share
- Dramas are most prevalent genre across all major markets

### Audience Insights

- Adult content dominates (65% in US markets)
- Significant age group gaps in international markets (Japan: 8% Kids content)
- Market-specific preferences evident in genre consumption patterns

### Strategic Opportunities

- Clear content gaps in Kids and Teen segments across key markets
- Genre saturation in Drama categories creating diversification opportunities
- International expansion potential through targeted content development

## 💡 Business Recommendations

- **Market-Specific Content** – Create genre specialization by country to differentiate
  offerings.
- **Data-Driven Planning** – Shift from geographic to demographic-first content strategy.
- **Release Strategy** – Schedule major releases in Q4 and kids content during summer
  vacations.
- **Market-Specific Content** – Create genre specialization by country to differentiate
  offerings.
- **Genre Diversification** – Reduce Drama over-concentration by expanding Documentary
  and Comedy investments.

## 🚀 How to Run This Project

### Prerequisites

- Python 3.8+
- Power BI Desktop
- Jupyter Notebook

### Installation Steps

1. **Clone the repository**

```bash
git clone https://github.com/bagasgm/Netflix-Dataset-Analysis.git
cd Netflix-Dataset-Analysis
```

2. **Open netflix_dataset_analysis.ipynb notebook**

```bash
jupyter notebook netflix_dataset_analysis.ipynb
```

3. **Load the data from Python notebook into MySQL/PostgreSQL/MS SQL Server**

- Create a Database in SQL
- Run Python code to load data into SQL database
- open **netflix_dataset_sql_queries.sql**

4. **Connect the SQL Database to Power BI**

- Open **netflix_dataset_sql_queries.sql**
- Create interactive dashboard in Power BI

## 💼 Skills Demonstrated

- **Data Cleaning & Preprocessing** – Handling complex missing value scenarios
- **Feature Engineering** – Creating meaningful business intelligence features
- **SQL Analytics** – Advanced queries for market and demographic analysis
- **Database Management** – PostgreSQL integration and optimization
- **Business Strategy** – Translating data insights into actionable content strategy
- **International Market Analysis** – Cross-cultural content optimization
- **End-to-End Project Execution** – Complete analytics pipeline implementation

## 📬 Contact

📧 Email: bagas.mamun@gmail.com
📱 LinkedIn: linkedin.com/in/bagasmamun

For any questions or collaboration opportunities, feel free to reach out.
