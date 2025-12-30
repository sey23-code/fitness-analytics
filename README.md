# Fitness Analytics Dashboard

## Overview
This project explores large-scale fitness and health data using SQL and Power BI to uncover trends in physical activity, calorie expenditure, sleep, and stress levels. The analysis focuses on both population-level patterns and individual-level performance, including a deeper dive into a participant with the highest average calories burned.

The project emphasizes reproducible data analysis, SQL-driven feature engineering, and interactive visual storytelling.

## Dataset
- Source: Health and fitness activity dataset  
- Scale: ~680,000 daily activity records  
- Granularity: Daily participant-level observations  
- Key fields:
  - Activity type  
  - Calories burned  
  - Daily steps  
  - Sleep duration  
  - Stress levels  
  - Demographics (age, gender, health condition)

---

## Tools & Technologies
- SQL (SQLite) – data cleaning, aggregation, window functions  
- DB Browser for SQLite – query execution and data export  
- Power BI – interactive dashboards and visual analytics  

---

## Key Analyses
- Identified most popular physical activities across participants
- Compared individual performance against population averages using SQL window functions
- Analyzed exercise frequency versus stress levels
- Examined average sleep duration across stress categories
- Conducted a case study on a high-performing participant with the highest average calories burned
- Built interactive Power BI visualizations including:
  - Clustered column charts
  - Combo (column + line) charts
  - Donut charts
  - Scatter plots

## How to Reproduce
1. Load `health_fitness_data.csv` into SQLite
2. Run queries from `sql/fitness_analytics.sql`
3. Export query results as CSV files
4. Load processed CSVs into Power BI
5. Open `fitness_analytics_dashboard.pbix` to explore the dashboard
