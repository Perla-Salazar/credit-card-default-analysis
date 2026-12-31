-- STEP 5. Take only the clients who are up to date today.
-- Does having been late BEFORE still matter?

WITH past AS (                           -- months with a delay, April to August
    SELECT client_id, SUM(CASE WHEN months_late > 0 THEN 1 ELSE 0 END) AS past_delays
    FROM monthly_status
    WHERE month < '2005-09'
    GROUP BY client_id
),
up_to_date AS (                          -- clients with no delay in September
    SELECT client_id
    FROM monthly_status
    WHERE month = '2005-09' AND months_late = 0
)
SELECT
    p.past_delays,
    COUNT(*)                           AS clients,
    ROUND(100.0 * AVG(c.defaulted), 1) AS default_rate_pct
FROM up_to_date AS u
JOIN past       AS p ON p.client_id = u.client_id
JOIN clients    AS c ON c.client_id = u.client_id
GROUP BY p.past_delays
ORDER BY p.past_delays;
