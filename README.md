# Manufacturing Operations Dashboard
## Dashboard Screenshots

### 1. Overview
![Overview](https://github.com/Nancy2132/Manufacturing-Dashboard-Powerbi/blob/939ae86ddabe1cf498beb36638f50b0f9d3f16f9/Screenshots/Overview.png)

### 2. Production
![Production](https://github.com/Nancy2132/Manufacturing-Dashboard-Powerbi/blob/03375f5eb2a4814ea339e51e562d3884d4ae21f5/Screenshots/Production.png)

### 3. Attendance
![Attendance](https://github.com/Nancy2132/Manufacturing-Dashboard-Powerbi/blob/03375f5eb2a4814ea339e51e562d3884d4ae21f5/Screenshots/Attendance.png)

### 4. Manpower
![Manpower](https://github.com/Nancy2132/Manufacturing-Dashboard-Powerbi/blob/03375f5eb2a4814ea339e51e562d3884d4ae21f5/Screenshots/Manpower.png)

### 5. Key Insights
![Key Insights](https://github.com/Nancy2132/Manufacturing-Dashboard-Powerbi/blob/03375f5eb2a4814ea339e51e562d3884d4ae21f5/Screenshots/Key%20Insights.png)

A Power BI dashboard that brings production, attendance and manpower data
into one view, so plant performance can be checked against targets.

## Business problem
Production output, employee attendance and manpower availability were held
in separate tables, which made it hard to see how they affect each other.
The aim was to show target achievement, defects, attendance and manpower
gaps by month, shift and department.

## Data
- Source: MySQL database `manufacturing_analysis`
- Period: January to June 2026
- Tables: production (14,880 rows), attendance (77,500), manpower (2,325),
  employees (500), departments (5), shifts (3)
- Dataset type:Public dataset from Kaggle

## What I did
- Loaded the tables from MySQL and cleaned them in Power Query
  (trimmed text, fixed data types, renamed columns)
- Built a star-schema style model with a Date table and relationships
- Wrote 11 DAX measures: Total Actual Units, Total Target Units, Achievement %,
  Defect %, Total Present, Total Absent, Attendance %, Total Required Manpower,
  Total Available Manpower, Manpower Gap, Total Overtime Hours
- Checked every measure against the source data
- Designed 4 report pages (Overview, Production, Attendance, Manpower) plus a
  Key Insights page, with Month, Shift and Department slicers and
  page navigation

## Key findings
1. Production reached 98.67% of target (1,512,678 actual vs 1,533,075 target).
2. Line 4 produced the most units and has a slightly higher defect rate
   (2.68% vs 2.64% on the other lines).
3. February's lower output reflects fewer working days, not weaker performance.
4. Attendance was 92.49%, ranging from 92.13% (Maintenance) to 92.78%
   (Quality Control) by department.
5. The manpower gap is 5,819 people (7.5% of requirement), and Production
   accounts for 2,723 of it (about 47%).

## Tools
Power BI, DAX, Power Query, MySQL

## Files
- manufacturing_project.pbix: the Power BI report
- Data/: raw data files
- SQL/: database script
- Docs/: project plan
- Screenshots/: images of each report page
- Assets/: background image, theme and icons
## Recommendations
1. Review rostering and absence follow-up on Shift A first: it has the largest manpower gap (2,231) and the lowest attendance (92.38%).
2. Prioritise hiring or cross-training in Production, which accounts for about 47% of the manpower shortfall.
3. Run a quality check on Line 4, which has the highest defect rate (2.68%).
