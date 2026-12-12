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
WITH line_downtime AS (
    SELECT
        line,
        facility,
        SUM(downtime_minutes) AS total_minutes
    FROM downtime_data
    GROUP BY line, facility
),

downtime_rank AS (
    SELECT
        line,
        facility,
        total_minutes,
        ROW_NUMBER() OVER (
            PARTITION BY facility
            ORDER BY total_minutes DESC
        ) AS rank_by_facility
    FROM line_downtime
)

SELECT
    facility,
    line,
    total_minutes
FROM downtime_rank
WHERE rank_by_facility = 1;

-- 5. Highest downtime reason within each facility and production line

WITH reason_downtime AS (
    SELECT
        facility,
        line,
        downtime_reason,
        SUM(downtime_minutes) AS total_downtime_minutes
    FROM downtime_data
    GROUP BY facility, line, downtime_reason
),

reason_ranking AS (
    SELECT
        facility,
        line,
        downtime_reason,
        total_downtime_minutes,
        ROW_NUMBER() OVER (
            PARTITION BY facility, line
            ORDER BY total_downtime_minutes DESC
        ) AS reason_rank
    FROM reason_downtime
)

SELECT
    facility,
    line,
    downtime_reason,
    total_downtime_minutes
FROM reason_ranking
WHERE reason_rank = 1;
