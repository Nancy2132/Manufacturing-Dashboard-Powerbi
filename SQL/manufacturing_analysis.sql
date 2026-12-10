CREATE DATABASE manufacturing_analysis;
USE manufacturing_analysis;

-- 1. Overall production KPIs
SELECT SUM(Actual_Units) AS total_actual,
       SUM(Target_Units) AS total_target,
       ROUND(SUM(Actual_Units) / SUM(Target_Units) * 100, 2) AS achievement_pct,
       ROUND(SUM(Defect_Units) / SUM(Actual_Units) * 100, 2) AS defect_pct
FROM production;

-- 2. Actual vs target by shift
SELECT s.Shift_Name,
       SUM(p.Actual_Units) AS actual_units,
       SUM(p.Target_Units) AS target_units
FROM production p
JOIN shifts s ON p.Shift_ID = s.Shift_ID
GROUP BY s.Shift_Name
ORDER BY s.Shift_Name;

-- 3. Attendance % by department
SELECT d.Department_Name,
       ROUND(SUM(a.Attendance_Status = 'Present') / COUNT(*) * 100, 2) AS attendance_pct
FROM attendance a
JOIN departments d ON a.Department_ID = d.Department_ID
GROUP BY d.Department_Name
ORDER BY attendance_pct DESC;

-- 4. Manpower gap by department
SELECT d.Department_Name,
       SUM(m.Required_Manpower) AS required,
       SUM(m.Available_Manpower) AS available,
       SUM(m.Required_Manpower) - SUM(m.Available_Manpower) AS manpower_gap
FROM manpower m
JOIN departments d ON m.Department_ID = d.Department_ID
GROUP BY d.Department_Name
ORDER BY manpower_gap DESC;

-- 5. Monthly production
SELECT DATE_FORMAT(`Date`, '%Y-%m') AS month,
       SUM(Actual_Units) AS actual_units,
       SUM(Target_Units) AS target_units
FROM production
GROUP BY month
ORDER BY month;