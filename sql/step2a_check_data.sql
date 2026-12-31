-- STEP 2a. Check the data before trusting it.
-- Code 1 means "one month late". Is it used the same way every month?

SELECT
    month,
    COUNT(*)                                                       AS clients,
    COUNT(*) - COUNT(DISTINCT client_id)                           AS repeated_clients,
    SUM(CASE WHEN status_code IS NULL OR balance IS NULL
             THEN 1 ELSE 0 END)                                    AS missing_values,
    SUM(CASE WHEN status_code = 1 THEN 1 ELSE 0 END)               AS one_month_late,
    SUM(CASE WHEN status_code = 2 THEN 1 ELSE 0 END)               AS two_months_late,
    SUM(CASE WHEN status_code IN (0, -2) THEN 1 ELSE 0 END)        AS undocumented_codes
FROM monthly_status
GROUP BY month
ORDER BY month;
