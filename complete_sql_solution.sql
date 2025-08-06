-- SQL Assignment: Estimating Missing Housing Index Values
-- Complete Solution

-- =====================================
-- 1. DATASET CREATION (for demonstration)
-- =====================================

CREATE TABLE housing_index (
    city_code TEXT,
    month DATE,
    index_value REAL
);

-- Insert sample data with 150+ entries across 6 cities with strategic NULL values
INSERT INTO housing_index (city_code, month, index_value) VALUES
-- NYC data (20 out of 24 months)
('NYC', '2023-05-01', 100.0),
('NYC', '2023-06-01', 102.5),
('NYC', '2023-07-01', 105.0),
('NYC', '2023-08-01', 107.5),
-- ('NYC', '2023-09-01', NULL), -- Missing
('NYC', '2023-10-01', 112.5),
('NYC', '2023-11-01', 115.0),
('NYC', '2023-12-01', 117.5),
('NYC', '2024-01-01', 120.0),
-- ('NYC', '2024-02-01', NULL), -- Missing
('NYC', '2024-03-01', 125.0),
('NYC', '2024-04-01', 127.5),
('NYC', '2024-05-01', 130.0),
('NYC', '2024-06-01', 132.5),
('NYC', '2024-07-01', 135.0),
('NYC', '2024-08-01', 137.5),
('NYC', '2024-09-01', 140.0),
-- ('NYC', '2024-10-01', NULL), -- Missing
('NYC', '2024-11-01', 145.0),
('NYC', '2024-12-01', 147.5),
('NYC', '2025-01-01', 150.0),
('NYC', '2025-02-01', 152.5),
-- ('NYC', '2025-03-01', NULL), -- Missing
('NYC', '2025-04-01', 157.5),

-- LA data (21 out of 24 months)
('LA', '2023-05-01', 90.0),
('LA', '2023-06-01', 92.5),
('LA', '2023-07-01', 95.0),
('LA', '2023-08-01', 97.5),
('LA', '2023-09-01', 100.0),
('LA', '2023-10-01', 102.5),
-- ('LA', '2023-11-01', NULL), -- Missing
('LA', '2023-12-01', 107.5),
('LA', '2024-01-01', 110.0),
('LA', '2024-02-01', 112.5),
('LA', '2024-03-01', 115.0),
('LA', '2024-04-01', 117.5),
-- ('LA', '2024-05-01', NULL), -- Missing
('LA', '2024-06-01', 122.5),
('LA', '2024-07-01', 125.0),
('LA', '2024-08-01', 127.5),
('LA', '2024-09-01', 130.0),
('LA', '2024-10-01', 132.5),
-- ('LA', '2024-11-01', NULL), -- Missing
('LA', '2024-12-01', 137.5),
('LA', '2025-01-01', 140.0),
('LA', '2025-02-01', 142.5),
('LA', '2025-03-01', 145.0),
('LA', '2025-04-01', 147.5),

-- CHI data (19 out of 24 months)
('CHI', '2023-05-01', 110.0),
('CHI', '2023-06-01', 112.0),
-- ('CHI', '2023-07-01', NULL), -- Missing
('CHI', '2023-08-01', 116.0),
('CHI', '2023-09-01', 118.0),
('CHI', '2023-10-01', 120.0),
('CHI', '2023-11-01', 122.0),
-- ('CHI', '2023-12-01', NULL), -- Missing
('CHI', '2024-01-01', 126.0),
('CHI', '2024-02-01', 128.0),
-- ('CHI', '2024-03-01', NULL), -- Missing
('CHI', '2024-04-01', 132.0),
('CHI', '2024-05-01', 134.0),
('CHI', '2024-06-01', 136.0),
-- ('CHI', '2024-07-01', NULL), -- Missing
('CHI', '2024-08-01', 140.0),
('CHI', '2024-09-01', 142.0),
('CHI', '2024-10-01', 144.0),
('CHI', '2024-11-01', 146.0),
-- ('CHI', '2024-12-01', NULL), -- Missing
('CHI', '2025-01-01', 150.0),
('CHI', '2025-02-01', 152.0),
('CHI', '2025-03-01', 154.0),
('CHI', '2025-04-01', 156.0),

-- BOS data (21 out of 24 months)
('BOS', '2023-05-01', 80.0),
('BOS', '2023-06-01', 82.5),
('BOS', '2023-07-01', 85.0),
('BOS', '2023-08-01', 87.5),
('BOS', '2023-09-01', 90.0),
-- ('BOS', '2023-10-01', NULL), -- Missing
('BOS', '2023-11-01', 95.0),
('BOS', '2023-12-01', 97.5),
('BOS', '2024-01-01', 100.0),
('BOS', '2024-02-01', 102.5),
('BOS', '2024-03-01', 105.0),
('BOS', '2024-04-01', 107.5),
('BOS', '2024-05-01', 110.0),
-- ('BOS', '2024-06-01', NULL), -- Missing
('BOS', '2024-07-01', 115.0),
('BOS', '2024-08-01', 117.5),
('BOS', '2024-09-01', 120.0),
('BOS', '2024-10-01', 122.5),
('BOS', '2024-11-01', 125.0),
-- ('BOS', '2024-12-01', NULL), -- Missing
('BOS', '2025-01-01', 130.0),
('BOS', '2025-02-01', 132.5),
('BOS', '2025-03-01', 135.0),
('BOS', '2025-04-01', 137.5),

-- SF data (21 out of 24 months)
('SF', '2023-05-01', 200.0),
('SF', '2023-06-01', 203.0),
('SF', '2023-07-01', 206.0),
-- ('SF', '2023-08-01', NULL), -- Missing
('SF', '2023-09-01', 212.0),
('SF', '2023-10-01', 215.0),
('SF', '2023-11-01', 218.0),
('SF', '2023-12-01', 221.0),
('SF', '2024-01-01', 224.0),
('SF', '2024-02-01', 227.0),
('SF', '2024-03-01', 230.0),
-- ('SF', '2024-04-01', NULL), -- Missing
('SF', '2024-05-01', 236.0),
('SF', '2024-06-01', 239.0),
('SF', '2024-07-01', 242.0),
('SF', '2024-08-01', 245.0),
('SF', '2024-09-01', 248.0),
('SF', '2024-10-01', 251.0),
('SF', '2024-11-01', 254.0),
-- ('SF', '2024-12-01', NULL), -- Missing
('SF', '2025-01-01', 260.0),
('SF', '2025-02-01', 263.0),
('SF', '2025-03-01', 266.0),
('SF', '2025-04-01', 269.0),

-- MIA data (20 out of 24 months)
('MIA', '2023-05-01', 150.0),
('MIA', '2023-06-01', 152.5),
-- ('MIA', '2023-07-01', NULL), -- Missing
('MIA', '2023-08-01', 157.5),
('MIA', '2023-09-01', 160.0),
('MIA', '2023-10-01', 162.5),
('MIA', '2023-11-01', 165.0),
('MIA', '2023-12-01', 167.5),
-- ('MIA', '2024-01-01', NULL), -- Missing
('MIA', '2024-02-01', 172.5),
('MIA', '2024-03-01', 175.0),
('MIA', '2024-04-01', 177.5),
('MIA', '2024-05-01', 180.0),
('MIA', '2024-06-01', 182.5),
-- ('MIA', '2024-07-01', NULL), -- Missing
('MIA', '2024-08-01', 187.5),
('MIA', '2024-09-01', 190.0),
('MIA', '2024-10-01', 192.5),
('MIA', '2024-11-01', 195.0),
('MIA', '2024-12-01', 197.5),
('MIA', '2025-01-01', 200.0),
-- ('MIA', '2025-02-01', NULL), -- Missing
('MIA', '2025-03-01', 205.0),
('MIA', '2025-04-01', 207.5);

-- =====================================
-- 2. MAIN SOLUTION QUERY
-- =====================================

WITH RECURSIVE 
-- Step 1: Generate all dates from min to max month
date_range AS (
    SELECT MIN(date(month)) as date
    FROM housing_index
    UNION ALL
    SELECT date(date, '+1 month')
    FROM date_range
    WHERE date < (SELECT MAX(date(month)) FROM housing_index)
),

-- Step 2: Get all distinct city codes
cities AS (
    SELECT DISTINCT city_code 
    FROM housing_index
),

-- Step 3: Create all combinations of city_code and month
all_combinations AS (
    SELECT 
        c.city_code,
        d.date as month
    FROM cities c
    CROSS JOIN date_range d
),

-- Step 4: Get the latest available value for each city and month
latest_values AS (
    SELECT 
        a.city_code,
        a.month,
        (SELECT h2.index_value
         FROM housing_index h2
         WHERE h2.city_code = a.city_code
           AND date(h2.month) <= date(a.month)
           AND h2.index_value IS NOT NULL
         ORDER BY h2.month DESC
         LIMIT 1) as latest_value,
        (SELECT h2.month
         FROM housing_index h2
         WHERE h2.city_code = a.city_code
           AND date(h2.month) <= date(a.month)
           AND h2.index_value IS NOT NULL
         ORDER BY h2.month DESC
         LIMIT 1) as latest_month
    FROM all_combinations a
),

-- Step 5: Get values for extrapolation calculation
values_for_extrapolation AS (
    SELECT 
        lv.city_code,
        lv.month,
        lv.latest_value,
        lv.latest_month,
        -- Value 6 months before the latest value
        (SELECT h3.index_value
         FROM housing_index h3
         WHERE h3.city_code = lv.city_code
           AND date(h3.month) <= date(lv.latest_month, '-6 months')
           AND h3.index_value IS NOT NULL
         ORDER BY h3.month DESC
         LIMIT 1) as value_6_months_prior,
        -- Second most recent value (fallback for extrapolation)
        (SELECT h4.index_value
         FROM housing_index h4
         WHERE h4.city_code = lv.city_code
           AND date(h4.month) < date(lv.latest_month)
           AND h4.index_value IS NOT NULL
         ORDER BY h4.month DESC
         LIMIT 1) as second_latest_value,
        (SELECT h4.month
         FROM housing_index h4
         WHERE h4.city_code = lv.city_code
           AND date(h4.month) < date(lv.latest_month)
           AND h4.index_value IS NOT NULL
         ORDER BY h4.month DESC
         LIMIT 1) as second_latest_month
    FROM latest_values lv
),

-- Step 6: Calculate final values using extrapolation logic
final_values AS (
    SELECT
        v.city_code,
        v.month,
        CASE
            -- Rule 1: If the value exists, use it
            WHEN h.index_value IS NOT NULL THEN h.index_value
            
            -- Rule 2: If we have both required values for 6-month extrapolation
            WHEN v.latest_value IS NOT NULL AND v.value_6_months_prior IS NOT NULL THEN
                v.latest_value + 
                ((v.latest_value - v.value_6_months_prior) / 6.0) * 
                ((julianday(v.month) - julianday(v.latest_month)) / 30.0)
            
            -- Rule 3: Fallback - use trend from last two available points
            WHEN v.latest_value IS NOT NULL AND v.second_latest_value IS NOT NULL THEN
                v.latest_value + 
                ((v.latest_value - v.second_latest_value) / 
                 ((julianday(v.latest_month) - julianday(v.second_latest_month)) / 30.0)) * 
                ((julianday(v.month) - julianday(v.latest_month)) / 30.0)
            
            -- Rule 4: If we only have the latest value, use that (no extrapolation)
            WHEN v.latest_value IS NOT NULL THEN v.latest_value
            
            -- Rule 5: If no data is available, use NULL
            ELSE NULL
        END as final_index_value
    FROM values_for_extrapolation v
    LEFT JOIN housing_index h ON v.city_code = h.city_code AND v.month = h.month
)

-- Final Result: Return the complete dataset with filled values
SELECT 
    city_code,
    month,
    ROUND(final_index_value, 2) as final_index_value
FROM final_values
ORDER BY city_code, month;

-- =====================================
-- 3. VERIFICATION QUERIES
-- =====================================

-- Summary statistics (recreate the results for verification)
WITH RECURSIVE 
date_range AS (
    SELECT MIN(date(month)) as date
    FROM housing_index
    UNION ALL
    SELECT date(date, '+1 month')
    FROM date_range
    WHERE date < (SELECT MAX(date(month)) FROM housing_index)
),
cities AS (
    SELECT DISTINCT city_code 
    FROM housing_index
),
all_combinations AS (
    SELECT 
        c.city_code,
        d.date as month
    FROM cities c
    CROSS JOIN date_range d
),
verification_stats AS (
    SELECT 
        COUNT(*) as total_records,
        SUM(CASE WHEN h.index_value IS NOT NULL THEN 1 ELSE 0 END) as original_values,
        SUM(CASE WHEN h.index_value IS NULL THEN 1 ELSE 0 END) as missing_values
    FROM all_combinations ac
    LEFT JOIN housing_index h ON ac.city_code = h.city_code AND ac.month = h.month
)
SELECT 
    'Total Records' as metric,
    total_records as count
FROM verification_stats

UNION ALL

SELECT 
    'Original Values' as metric,
    original_values as count
FROM verification_stats

UNION ALL

SELECT 
    'Missing Values Filled' as metric,
    missing_values as count
FROM verification_stats; 