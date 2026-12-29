# 👥 Employee Attrition & Workforce Retention Intelligence System

### Who is leaving, and why?

## 📌 About the Project
This is an HR data analytics project designed to find out which employees are leaving a company and what factors are linked to it.

The project uses **Excel, MySQL and Power BI** to convert HR data into meaningful business insights and support better employee retention decisions.

## 🎯 Project Objectives
- Measure the overall attrition rate
- Understand attrition by department, job role, age group, tenure and income band
- Find out how overtime is linked to attrition
- Identify employees who may be at risk of leaving
- Build an interactive one-page dashboard for HR decision making

## 🛠 Tools & Technologies
| Technology | Application |
|---|---|
| Excel | Data cleaning, helper columns and 5 pivot tables |
| MySQL | Database management, SQL queries and risk score view |
| Power BI | DAX measures and interactive dashboard |

## 📊 Dashboard Overview
**One-page interactive dashboard**
- KPI cards: Total Employees, Employees Left, Attrition Rate, Average Monthly Income
- Slicers: Department, AgeGroup, OverTime
- Charts: Attrition by Department, JobRole, TenureBand, OverTime, IncomeBand and AgeGroup

## 🗄 Database Overview
Database: `hr_attrition`

| Database Table / View | Records |
|---|---|
| employees | 1,470 |
| vw_employee_risk (view) | 1,470 |

Risk levels from the view: **High 87, Medium 393, Low 990**.

## ✨ Key Features
- Clean dataset with 4 helper columns (AttritionFlag, AgeGroup, IncomeBand, TenureBand)
- 5 Excel pivot tables with written findings
- 10 SQL queries (GROUP BY, WHERE, HAVING) and a risk-score view
- Interactive slicers and cross-filtering in Power BI
- Full documentation PDF with screenshots

## 🔍 Key Findings
- 237 of 1,470 employees left: **16.1% attrition**
- OverTime employees leave far more: **30.5% vs 10.4%**
- Highest attrition role: **Sales Representative (39.8%)**, lowest: Research Director (2.5%)
- Employees **under 25** (39.2%) and in their **first year** (34.9%) leave the most
- **Low income band** leaves most (28.6%)
- 44 of the 87 high-risk employees are still with the company

## 🔄 Project Workflow
```mermaid
flowchart TD
    A[Raw HR Data - CSV] --> B[Excel: Cleaning and Pivot Tables]
    B --> C[Clean Data - CSV]
    C --> D[MySQL: Database and Queries]
    D --> E[Power BI: Dashboard]
    E --> F[Business Insights]
```

## 📁 Project Structure
```
HR-Attrition-Analytics/
├── 01_Dataset/
│   ├── Raw_Data/
│   └── Clean_Data/
├── 02_Excel/
├── 03_MySQL/
├── 04_PowerBI/
├── 05_Documentation/
├── 06_Screenshots/
└── README.md
```

## 📚 Learning Outcomes
- SQL querying and database management
- Data cleaning using Excel
- Building pivot tables and helper columns
- Creating DAX measures in Power BI
- Designing an interactive dashboard
- Turning data into business recommendations

## 💼 Business Value
- Understand why employees leave
- Spot high-risk groups early
- Support HR decisions on overtime, pay and onboarding

## 🚀 Future Improvements
- Add a Retention Watchlist page
- Add a prediction model for attrition
- Use a larger and more recent dataset

## 👤 Author
**Vignesh R**
Data Analytics and Business Course

*Dataset: IBM HR Analytics Employee Attrition (fictional data created for learning).*
