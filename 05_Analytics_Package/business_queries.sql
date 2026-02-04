-- Query 1: Total Library Usage by Department
SELECT d.department_name,
       COUNT(f.fact_id) AS total_usage
FROM library_usage_fact f
JOIN dim_department d ON f.department_key = d.department_key
GROUP BY d.department_name
ORDER BY total_usage DESC;

-- Query 2: Monthly Usage Trends
SELECT t.year, t.month_name,
       COUNT(f.fact_id) AS usage_count
FROM library_usage_fact f
JOIN dim_time t ON f.time_key = t.time_key
GROUP BY t.year, t.month_name
ORDER BY t.year, t.month;

-- Query 3: Peak Study Room Usage
SELECT r.room_number, r.time_slot,
       COUNT(f.fact_id) AS booking_count
FROM library_usage_fact f
JOIN dim_room r ON f.room_key = r.room_key
GROUP BY r.room_number, r.time_slot
ORDER BY booking_count DESC;

-- Query 4: Average Loan Duration by Department
SELECT d.department_name,
       AVG(f.loan_duration_days) AS avg_loan_days
FROM library_usage_fact f
JOIN dim_department d ON f.department_key = d.department_key
GROUP BY d.department_name;

-- Query 5: Top 10 Most Used Resources
SELECT r.resource_type,
       COUNT(f.fact_id) AS usage_count
FROM library_usage_fact f
JOIN dim_resource r ON f.resource_key = r.resource_key
GROUP BY r.resource_type
ORDER BY usage_count DESC
LIMIT 10;

-- Query 6: Digital vs Physical Resource Usage
SELECT r.resource_type,
       SUM(f.download_count) AS total_downloads
FROM library_usage_fact f
JOIN dim_resource r ON f.resource_key = r.resource_key
GROUP BY r.resource_type;

-- Query 7: Daily Operational Metrics
SELECT t.full_date,
       COUNT(f.fact_id) AS daily_usage
FROM library_usage_fact f
JOIN dim_time t ON f.time_key = t.time_key
GROUP BY t.full_date;

-- Query 8: Usage by Student Type
SELECT s.user_type,
       COUNT(f.fact_id) AS usage_count
FROM library_usage_fact f
JOIN dim_student s ON f.student_key = s.student_key
GROUP BY s.user_type;

-- Query 9: Engineering Digital Downloads in March
SELECT COUNT(f.fact_id) AS total_downloads
FROM library_usage_fact f
JOIN dim_department d ON f.department_key = d.department_key
JOIN dim_time t ON f.time_key = t.time_key
WHERE d.department_name = 'Engineering'
  AND t.month = 3;

-- Query 10: Yearly Usage Summary
SELECT t.year,
       COUNT(f.fact_id) AS yearly_usage
FROM library_usage_fact f
JOIN dim_time t ON f.time_key = t.time_key
GROUP BY t.year;
