-- Project: Manufacturing Performance Insights
-- File: 01_downtime_analysis.sql
-- Purpose: Analyze manufacturing downtime to identify
--          major causes and areas for improvement.

-- 1. Total downtime by reason
SELECT
    downtime_reason,
    SUM(downtime_minutes) AS total_minutes
FROM downtime_data
GROUP BY downtime_reason
ORDER BY total_minutes DESC;

-- 2. Total downtime by production line
SELECT
    line,
    SUM(downtime_minutes) AS total_minutes
FROM downtime_data
GROUP BY line
ORDER BY total_minutes DESC;

-- 3. Total downtime by facility and line
SELECT
    facility,
    line,
    SUM(downtime_minutes) AS total_minutes
FROM downtime_data
GROUP BY facility, line
ORDER BY total_minutes DESC;

-- 4. Highest downtime line within each facility
