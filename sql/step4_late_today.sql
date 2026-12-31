-- STEP 4. Does being late TODAY predict default?

SELECT
    CASE
        WHEN m.months_late = 0 THEN '0 (up to date)'
        WHEN m.months_late = 1 THEN '1 month'
        WHEN m.months_late = 2 THEN '2 months'
        ELSE '3 or more months'
    END                                AS late_in_september,
    COUNT(*)                           AS clients,
    ROUND(100.0 * AVG(c.defaulted), 1) AS default_rate_pct
FROM clients AS c
JOIN monthly_status AS m ON m.client_id = c.client_id
WHERE m.month = '2005-09'
GROUP BY late_in_september
ORDER BY late_in_september;
