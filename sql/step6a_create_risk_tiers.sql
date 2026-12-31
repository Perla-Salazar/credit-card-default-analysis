-- STEP 6a. Put every client in one of four risk tiers.
-- Only information the bank already has in September is used here.

CREATE VIEW client_tiers AS
WITH summary AS (
    SELECT
        client_id,
        MAX(CASE WHEN month = '2005-09' THEN months_late END) AS late_today,
        MAX(CASE WHEN month = '2005-09' THEN balance END)     AS balance,
        MAX(CASE WHEN month < '2005-09' THEN months_late END) AS worst_past_delay
    FROM monthly_status
    GROUP BY client_id
)
SELECT
    s.client_id,
    s.late_today,
    s.balance,
    c.defaulted,
    CASE
        WHEN s.late_today >= 2      THEN '1. Two or more months late'
        WHEN s.late_today = 1       THEN '2. One month late'
        WHEN s.worst_past_delay > 0 THEN '3. Up to date, late before'
        ELSE                             '4. Never late'
    END AS tier
FROM summary AS s
JOIN clients AS c ON c.client_id = s.client_id;
