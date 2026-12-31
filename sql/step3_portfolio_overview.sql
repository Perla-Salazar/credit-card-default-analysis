-- STEP 3. How big is the problem?

SELECT
    COUNT(*)                                                        AS clients,
    SUM(c.defaulted)                                                AS defaults,
    ROUND(100.0 * AVG(c.defaulted), 1)                              AS default_rate_pct,
    ROUND(SUM(m.balance) / 1e6, 1)                                  AS balance_millions,
    ROUND(SUM(m.balance * c.defaulted) / 1e6, 1)                    AS money_at_risk_millions,
    ROUND(100.0 * SUM(m.balance * c.defaulted) / SUM(m.balance), 1) AS money_at_risk_pct
FROM clients AS c
JOIN monthly_status AS m ON m.client_id = c.client_id
WHERE m.month = '2005-09';
