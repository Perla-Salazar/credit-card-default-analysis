-- STEP 2b. Do the delay codes move one month at a time?
-- Nobody can be on time in one month and "two months late" in the next.

WITH steps AS (                          -- put each month next to the one before
    SELECT
        month,
        months_late,
        LAG(months_late) OVER (PARTITION BY client_id ORDER BY month) AS month_before
    FROM monthly_status
)
SELECT
    month,
    COUNT(*)                                                                 AS two_months_late,
    SUM(CASE WHEN month_before = 0 THEN 1 ELSE 0 END)                        AS not_late_the_month_before,
    ROUND(100.0 * SUM(CASE WHEN month_before = 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct
FROM steps
WHERE months_late = 2
  AND month > '2005-04'                  -- April has no month before it
GROUP BY month
ORDER BY month;
