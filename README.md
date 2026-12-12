# HR Analytics – Employee Attrition Analysis

An end-to-end HR Analytics project focused on analyzing employee attrition, identifying workforce trends, and generating actionable business insights using **Python, PostgreSQL, and Power BI**.

## 📌 Project Overview

Employee attrition is an important challenge for organizations because employee turnover can affect productivity, workforce stability, and business performance.

This project analyzes the IBM HR Analytics Employee Attrition dataset to understand employee turnover patterns and explore the factors associated with attrition.

The analysis combines Python-based data exploration, PostgreSQL queries, and interactive Power BI dashboards to transform raw HR data into meaningful insights.

## 🎯 Project Objectives

- Analyze overall employee attrition and turnover rate.
- Identify departments and job roles with higher attrition.
- Examine the relationship between overtime and employee attrition.
- Compare average monthly income of employees who stayed and left.
- Analyze attrition across age groups and experience levels.
- Explore job satisfaction and work-life balance patterns.
- Build interactive dashboards to support data-driven HR decisions.

## 📊 Dataset

**Dataset:** IBM HR Analytics Employee Attrition & Performance  
**Source:** Kaggle – Dataset shared by `pavansubhasht`

[View Dataset on Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

- Total Employees: 1,470
- Total Columns: 35
- Missing Values: 0
- Duplicate Records: 0

**Note:** The original dataset is not included in this repository. Please download it from the source and review its licensing terms before use.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis and exploration |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib & Seaborn | Data visualization |
| PostgreSQL | SQL queries and business analysis |
| Power BI | Interactive dashboards |

## 📁 Project Structure

```text
HR-Analytics-Employee-Attrition-Analysis/
│
├── python/
│   └── hr_analysis.py
│
├── sql/
│   ├── hr_analysis.sql
│   └── sql_practice_queries.sql
│
├── powerbi/
│   └── HR_Analytics_Dashboard.pbix
│
├── screenshots/
│   ├── HR_Analytics_Dashboard.png
│   └── Employee_Insights_Dashboard.png
│
└── README.md
```

## 🔍 Business Questions & SQL Analysis

The project answers the following business questions:

1. What is the overall employee attrition rate?
2. Which department has the highest attrition rate?
3. How does overtime affect employee attrition?
4. What is the difference in average monthly income between employees who stayed and left?
5. How is job satisfaction associated with attrition?
6. Which experience group has the highest attrition?
7. Which age group experiences higher attrition?
8. Which job roles have higher employee turnover?
9. How does work-life balance relate to attrition?
10. How does attrition vary across education fields?

## 💡 Key Insights

- **Overall Attrition:** 237 employees left the organization, resulting in an attrition rate of 16.12%.
- **Department Analysis:** Sales recorded the highest attrition rate at 20.63%, followed by HR at 19.05%.
- **Overtime Impact:** Employees working overtime had an attrition rate of 30.53%, compared with 10.44% among employees not working overtime.
- **Monthly Income:** Employees who left had an average monthly income of 4,787.09, compared with 6,832.74 for employees who stayed.
- **Experience Analysis:** Employees with 0–2 years at the company had an attrition rate of 29.82%.

These findings highlight workforce patterns that HR teams may investigate further.

## 📈 Power BI Dashboard

The project includes two interactive dashboard pages.

### 1. HR Analytics Dashboard

Provides an overview of workforce metrics, employee attrition, department-wise trends, and overtime analysis.

![HR Analytics Dashboard](screenshots/HR_Analytics_Dashboard.png)

### 2. Employee Insights Dashboard

Explores employee attrition across age groups, job roles, job satisfaction, and work-life balance.

![Employee Insights Dashboard](screenshots/Employee_Insights_Dashboard.png)

## ⚙️ How to Run the Project

### 1. Download the Dataset

- Download the dataset from the Kaggle source linked above.
- Place `HR_Analytics.csv` inside a local folder named `data`.

### 2. Run Python Analysis

Install the required libraries used by the Python script:

```bash
pip install pandas numpy matplotlib seaborn
```

Run the script from the project directory:

```bash
python python/hr_analysis.py
```

### 3. Run SQL Analysis

- Create a PostgreSQL database.
- Import the dataset into a table named `hr_employees`.
- Open `sql/hr_analysis.sql` in pgAdmin or your preferred SQL editor.
- Execute the queries to explore employee attrition trends.

### 4. Explore the Power BI Dashboard

- Open `powerbi/HR_Analytics_Dashboard.pbix` in Power BI Desktop.
- Update the dataset connection if required.
- Explore both dashboard pages using the available slicers and visualizations.

## 📝 Conclusion

This project demonstrates an end-to-end data analytics workflow, from data exploration and SQL-based analysis to interactive dashboard development.

By combining Python, PostgreSQL, and Power BI, the project converts HR data into meaningful insights that can help organizations better understand employee attrition and workforce trends.

**Disclaimer:** The analysis identifies patterns and associations in the dataset. It does not establish that any particular factor directly causes employee attrition.

---

**Project Category:** Data Analytics | HR Analytics | Business Intelligence

**Technologies:** Python | PostgreSQL | Power BI
