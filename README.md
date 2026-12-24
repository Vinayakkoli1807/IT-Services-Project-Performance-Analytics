# IT Services Project Performance & Delivery Analytics

## Project Overview
An end-to-end Business Intelligence and Data Analytics project designed to analyze IT services project performance, delivery efficiency, financial health, and resource utilization.

The project uses SQL Server, Python, and Power BI to transform project-related data into meaningful business insights and interactive dashboards.

## Business Problem
IT services companies manage multiple software development projects simultaneously. Monitoring project budgets, delivery timelines, revenue, profitability, and employee utilization can be challenging.

This project addresses these challenges by analyzing project data and answering important business questions.

## Project Objectives
- Identify projects exceeding their allocated budgets.
- Analyze delayed and on-time project deliveries.
- Evaluate project revenue and profitability.
- Identify high-value clients.
- Analyze employee utilization and resource allocation.
- Monitor overall project performance.
- Support data-driven business decisions.

## Technologies Used

| Technology | Purpose |
|---|---|
| SQL Server | Database management and business analysis |
| SQL | Data extraction, transformation, joins, CTEs, and analytical views |
| Python | Data generation and analysis |
| Pandas & NumPy | Data manipulation and processing |
| Power BI | Interactive dashboards and visualization |
| Power Query | Data transformation |
| DAX | Business metrics and KPIs |
| Jupyter Notebook | Python development and analysis |

## Project Workflow

1. **Data Preparation:** Generated and prepared project-related datasets.
2. **Database Development:** Created database tables and managed data using SQL Server.
3. **SQL Analysis:** Performed business analysis using SQL queries, joins, CTEs, aggregations, and analytical views.
4. **Data Transformation:** Prepared and transformed data for reporting.
5. **Dashboard Development:** Built interactive Power BI dashboards using DAX and Power Query.
6. **Business Insights:** Identified project performance trends and operational improvement opportunities.


## Power BI Dashboard

The interactive dashboard provides insights into project delivery, financial performance, and resource utilization.

Dashboard screenshots are available in the `dashboard_screenshots` folder.

## Project Structure

```text
IT-Services-Project-Performance-Analytics/
│
├── dashboard_screenshots/
├── data/
├── documentation/
├── notebooks/
├── powerbi/
├── sql/
│   ├── 01_Database_Setup/
│   ├── 02_Business_Analysis/
│   └── 03_Analytical_Views/
│
└── README.md
```

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/Vinayakkoli1807/IT-Services-Project-Performance-Analytics.git
```

### 2. Set Up SQL Server
- Install SQL Server and SQL Server Management Studio (SSMS).
- Open the SQL scripts inside the `sql` folder.
- Execute the database setup scripts in the required order.
- Execute business analysis queries and create analytical views.

### 3. Run Python Notebooks

Install the required libraries:

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

Open the notebooks using Jupyter Notebook and execute the required cells.

### 4. Open Power BI Dashboard
- Install Power BI Desktop.
- Open the `.pbix` file from the `powerbi` folder.
- Update the SQL Server connection to your local database if required.
- Refresh the data to explore the dashboard.

## Key Learnings
- Working with relational databases and SQL Server.
- Writing business-oriented SQL queries.
- Performing data analysis using Python.
- Creating analytical views for reporting.
- Developing interactive Power BI dashboards.
- Building business insights from operational and financial data.

## Author

**Vinayak Koli**

GitHub: [Vinayakkoli1807](https://github.com/Vinayakkoli1807)

---

