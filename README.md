#  Library Management System
A complete Library Management System built using Python, MySQL, and Power BI as part of my Data Analytics Internship.

##  Tools & Technologies
- **Python** (Pandas, Faker, Matplotlib, Seaborn)
- **MySQL** (MySQL Workbench)
- **Power BI** (Dashboard)
- **Jupyter Notebook**

##  Project Structure
library-management-project/
├── sql/
│   └── library_management.sql
├── data/
│   ├── books_clean.csv
│   ├── members.csv
│   ├── issue_return.csv
│   └── fines.csv
├── notebook/
│   └── library_analysis.ipynb
├── dashboard/
│   └── library_dashboard.pbix
└── README.md

##  Database Tables
| Table | Rows | Description |
|-------|------|-------------|
| books | 61 | Real book data from Kaggle |
| members | 50 | Library members |
| issue_return | 80 | Book issue & return records |
| fines | 32 | Late return fine records |

##  SQL Queries
-  Basic Queries (SELECT, WHERE, GROUP BY)
-  JOIN Queries (3 table joins)
-  Advanced Queries (HAVING, DATEDIFF, COALESCE)

##  Power BI Dashboard
- 4 KPI Cards (Books, Issues, Members, Fines)
- Category wise Books (Bar Chart)
- Most Borrowed Books (Bar Chart)
- Available vs Issued (Donut Chart)
- Monthly Issue Trend (Line Chart)
- Member Demographics (Bar Chart)
- Fine Collection (Gauge Chart)
- Book Issue Details (Table)

##  Key Insights
- Fiction is the most popular category (10 books)
- Animal Spirits & Automate The Boring Stuff are most borrowed
- Total fine collected: ₹435 out of ₹825
- 50 active members across Student, Staff & Public

##  Author
**Umaselvi M**
BSc Data Science — Manonmaniam Sundaranar University
Data Analytics Intern — Brassy Technologies

