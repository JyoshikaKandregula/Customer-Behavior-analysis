Customer Behavior Analysis

A data analytics project designed to analyze and visualize customer shopping behavior using Python, Power BI, and PostgreSQL.  
This project provides insights into customer purchase patterns, spending habits, and product preferences to help guide business decisions.
Project Overview
The Customer Behavior Analysis project helps businesses understand and visualize customer shopping patterns using data-driven insights.  
It bridges the gap between raw transactional data and actionable business intelligence through interactive dashboards built in Power BI.

Key objectives:
- Identify customer purchase trends
- Evaluate product category performance
- Understand subscription and discount behavior
- Provide interactive visualization for decision-making

This project solves those issues by:
- Automating data collection and cleaning
- Performing statistical analysis with Python
- Visualizing KPIs with Power BI dashboards
- Enabling interactive exploration with slicers and filters

System Architecture
Layers:
1. Data Source Layer – Excel or CSV dataset with around 3,900 transactions  
2. Data Processing Layer – Data cleaning and transformation in Python (Jupyter Notebook)  
3. Data Modeling Layer – KPI computation and relationships using Power BI DAX  
4. Visualization Layer – Interactive Power BI dashboard  
5. User Interaction Layer – Real-time filtering and drill-downs

 Tech Stack

| Tool                      | Purpose                                   |
|---------------------------|-------------------------------------------|                             |
| Python (Jupyter Notebook) | Data preprocessing and analysis           |
| Power BI Desktop          | Data modeling and dashboard visualization |
| Excel                     | Data cleaning and formatting              |
| PostgreSQL + pgAdmin      | Query execution and data management       |
| Power Query (M Language)  | Data transformation inside Power BI       |
| DAX                       | KPI and calculated measures               |

 Methodology
1. Data Collection: Import transactional data from Excel or CSV  
2. Data Cleaning: Handle missing values, standardize columns  
3. Transformation: Filter and reshape data using Power Query and Python  
4. Modeling: Create measures such as Total Revenue, Average Purchase Value, Retention Rate  
5. Visualization: Build interactive dashboards (bar charts, line graphs, donut charts, maps, KPIs)

Implementation
1. Data Preparation
Performed in Excel and Python to ensure clean and accurate input data.  
Handled:
- Duplicates and null values  
- Data type corrections  
- Column renaming for consistency  

2. Dashboard Development
- Imported cleaned data into Power BI  
- Defined relationships between customer, product, and transaction tables  
- Created interactive visuals and filters  

 3. KPI Metrics
- Total Revenue  
- Average Purchase Amount  
- Customer Retention Rate  
- Discount Utilization  
- Subscription Ratio

Dashboard Insights
Key observations from the Power BI dashboard:
- Female customers show higher spending frequency  
- Young adults contribute most to total revenue  
- Clothing and Accessories dominate sales categories  
- Non-subscribers bring higher revenue but lower retention  
- Discount users often spend above average  

Testing
Types of testing performed:
- Data Validation: Ensuring accuracy and completeness  
- Functional Testing: Filters, slicers, and visuals  
- Visualization Testing: KPI correctness and chart mapping  
- Performance Testing: Dashboard responsiveness  
- Usability Testing: Intuitive navigation for non-technical users  



