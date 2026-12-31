-- STEP 7. The bank cannot call 30,000 people. Who goes first?
-- Expected loss = chance of default in the client's tier x balance the client owes.

WITH tier_rates AS (                     -- chance of default in each tier
    SELECT tier, AVG(defaulted) AS default_rate
    FROM client_tiers
    GROUP BY tier
),
ranked AS (                              -- biggest expected loss gets call number 1
    SELECT
        t.balance * t.defaulted AS money_at_risk,
        ROW_NUMBER() OVER (ORDER BY r.default_rate * t.balance DESC, t.client_id) AS call_number,
        COUNT(*)     OVER ()    AS all_clients
    FROM client_tiers AS t
    JOIN tier_rates   AS r ON r.tier = t.tier
),
running AS (                             -- add up the money covered, call by call
    SELECT
        call_number,
        all_clients,
        SUM(money_at_risk) OVER (ORDER BY call_number) AS covered,
        SUM(money_at_risk) OVER ()                     AS total
    FROM ranked
)
SELECT
    call_number                                    AS clients_called,
    ROUND(100.0 * call_number / all_clients, 1)    AS pct_of_clients,
    ROUND(100.0 * covered / total, 1)              AS pct_of_money_at_risk
FROM running
WHERE call_number IN (1500, 3000, 4500, 6000, 9000)
ORDER BY call_number;
