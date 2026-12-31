-- STEP 6b. Compare the four tiers: how many clients, how risky, how much money.

SELECT
    tier,
    COUNT(*)                                                                      AS clients,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)                            AS pct_of_clients,
    ROUND(100.0 * AVG(defaulted), 1)                                              AS default_rate_pct,
    ROUND(100.0 * SUM(defaulted) / SUM(SUM(defaulted)) OVER (), 1)                AS pct_of_defaults,
    ROUND(100.0 * SUM(balance * defaulted) / SUM(SUM(balance * defaulted)) OVER (), 1) AS pct_of_money_at_risk
FROM client_tiers
GROUP BY tier
ORDER BY tier;
