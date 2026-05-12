
-- Semiconductor Quality Analysis
-- Dataset: UCI SECOM Manufacturing Dataset
-- Author: Ashkan Mirzahoseini

-- QUERY 1: Overall pass/fail summary
SELECT
    CASE WHEN "Pass/Fail" = 1 THEN 'Pass' ELSE 'Fail' END AS result,
    COUNT(*) AS batch_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM quality_data), 2) AS percentage
FROM quality_data
GROUP BY "Pass/Fail"
ORDER BY batch_count DESC;


-- QUERY 2: Top process variables with biggest difference between pass and fail
SELECT 'Variable 59' AS process_variable,
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "59" END), 4) AS pass_mean,
    ROUND(AVG(CASE WHEN "Pass/Fail" = -1 THEN "59" END), 4) AS fail_mean,
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "59" END) - 
          AVG(CASE WHEN "Pass/Fail" = -1 THEN "59" END), 4) AS mean_difference
FROM quality_data
UNION ALL
SELECT 'Variable 510',
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "510" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = -1 THEN "510" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "510" END) -
          AVG(CASE WHEN "Pass/Fail" = -1 THEN "510" END), 4)
FROM quality_data
UNION ALL
SELECT 'Variable 431',
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "431" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = -1 THEN "431" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "431" END) -
          AVG(CASE WHEN "Pass/Fail" = -1 THEN "431" END), 4)
FROM quality_data
UNION ALL
SELECT 'Variable 434',
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "434" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = -1 THEN "434" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "434" END) -
          AVG(CASE WHEN "Pass/Fail" = -1 THEN "430" END), 4)
FROM quality_data
UNION ALL
SELECT 'Variable 430',
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "430" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = -1 THEN "430" END), 4),
    ROUND(AVG(CASE WHEN "Pass/Fail" = 1 THEN "430" END) -
          AVG(CASE WHEN "Pass/Fail" = -1 THEN "430" END), 4)
FROM quality_data
ORDER BY mean_difference DESC;


-- QUERY 3: Average values of top variables by pass/fail result
SELECT
    CASE WHEN "Pass/Fail" = 1 THEN 'Pass' ELSE 'Fail' END AS result,
    COUNT(*) AS count,
    ROUND(AVG("59"), 4) AS avg_var59,
    ROUND(AVG("510"), 4) AS avg_var510,
    ROUND(AVG("431"), 4) AS avg_var431,
    ROUND(AVG("430"), 4) AS avg_var430,
    ROUND(AVG("434"), 4) AS avg_var434
FROM quality_data
GROUP BY "Pass/Fail";


-- QUERY 4: Variable 59 threshold analysis
SELECT
    COUNT(*) AS total_batches,
    SUM(CASE WHEN "59" < 4.0 THEN 1 ELSE 0 END) AS below_threshold,
    ROUND(SUM(CASE WHEN "59" < 4.0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)
        AS pct_below_threshold,
    ROUND(AVG(CASE WHEN "59" < 4.0 THEN
        CASE WHEN "Pass/Fail" = -1 THEN 1.0 ELSE 0.0 END END), 4)
        AS failure_rate_when_below
FROM quality_data;


-- QUERY 5: Top 10 passing batches by Variable 59
SELECT
    rowid AS batch_id,
    "Pass/Fail" AS result,
    ROUND("59", 4) AS var_59,
    ROUND("510", 4) AS var_510,
    ROUND("431", 4) AS var_431,
    ROUND("430", 4) AS var_430,
    ROUND("434", 4) AS var_434
FROM quality_data
WHERE "Pass/Fail" = 1
ORDER BY "59" DESC
LIMIT 10;
