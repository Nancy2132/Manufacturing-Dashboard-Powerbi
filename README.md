# Manufacturing Operations Dashboard

## Project Overview

A Power BI dashboard that brings production, attendance, and manpower data into one view, helping monitor plant performance against operational targets.

## Business Problem

Production output, employee attendance, and manpower availability were maintained in separate tables, making it difficult to understand how they affect each other.

The goal of this project was to analyse production target achievement, defects, employee attendance, and manpower gaps across different months, shifts, and departments.

## Tools & Technologies

- Power BI
- DAX
- Power Query
- MySQL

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

## Data

- **Source:** MySQL database (`manufacturing_analysis`)
- **Period:** January to June 2026
- **Dataset Type:** Public dataset from Kaggle
- **Tables:**

| Table | Records |
|---|---:|
| Production | 14,880 |
| Attendance | 77,500 |
| Manpower | 2,325 |
| Employees | 500 |
| Departments | 5 |
| Shifts | 3 |

## What I Did

- Loaded data from MySQL and performed data cleaning in Power Query, including trimming text, correcting data types, and renaming columns.
- Built a star-schema-style data model with a Date table and relationships.
- Created 11 DAX measures to analyse production, quality, attendance, and manpower.
- Validated measures against the source data.
- Designed four report pages: Overview, Production, Attendance, and Manpower.
- Created an additional Key Insights page.
- Added Month, Shift, and Department slicers along with page navigation.

### Key DAX Measures

- Total Actual Units
- Total Target Units
- Achievement %
- Defect %
- Total Present
- Total Absent
- Attendance %
- Total Required Manpower
- Total Available Manpower
- Manpower Gap
- Total Overtime Hours

## Key Findings

1. Production achieved **98.67% of the target**, with 1,512,678 actual units against 1,533,075 target units.
2. Line 4 recorded the highest production volume and a slightly higher defect rate (2.68%) compared with the other lines (2.64%).
3. February's lower production output was due to fewer working days rather than weaker production performance.
4. Overall attendance was **92.49%**, ranging from 92.13% in Maintenance to 92.78% in Quality Control.
5. The total manpower gap was **5,819 people**, representing 7.5% of the requirement. Production accounted for 2,723 of the gap (approximately 47%).

## Recommendations

1. Review rostering and absence follow-up on Shift A, which has the largest manpower gap (2,231) and the lowest attendance (92.38%).
2. Prioritise hiring or cross-training in Production, which accounts for approximately 47% of the total manpower shortfall.
3. Conduct a quality review on Line 4, which recorded the highest defect rate (2.68%).

## Project Files

- `manufacturing_project.pbix` – Power BI report file.
- `Data/` – Raw data files.
- `SQL/` – Database creation and SQL scripts.
- `Docs/` – Project documentation and plan.
- `Screenshots/` – Dashboard screenshots.
- `Assets/` – Background image, theme, and icons.
