-- STEP 1. Turn one wide sheet into two tidy tables.
-- The raw file has one row per client, with one column per month.
-- SQL is easier with one row per client AND month, so we stack the six months.

CREATE TABLE clients AS
SELECT
    ID                           AS client_id,
    LIMIT_BAL                    AS credit_limit,
    "default payment next month" AS defaulted        -- 1 = defaulted in October 2005
FROM raw_credit;

CREATE TABLE monthly_status AS
WITH stacked AS (
    SELECT ID AS client_id, '2005-09' AS month, PAY_0 AS status_code, BILL_AMT1 AS bill FROM raw_credit
    UNION ALL
    SELECT ID, '2005-08', PAY_2, BILL_AMT2 FROM raw_credit
    UNION ALL
    SELECT ID, '2005-07', PAY_3, BILL_AMT3 FROM raw_credit
    UNION ALL
    SELECT ID, '2005-06', PAY_4, BILL_AMT4 FROM raw_credit
    UNION ALL
    SELECT ID, '2005-05', PAY_5, BILL_AMT5 FROM raw_credit
    UNION ALL
    SELECT ID, '2005-04', PAY_6, BILL_AMT6 FROM raw_credit
)
SELECT
    client_id,
    month,
    status_code,                                                               -- original code, kept for checks
    CASE WHEN status_code > 0 THEN status_code ELSE 0 END AS months_late,      -- 0 = not late
    CASE WHEN bill > 0 THEN bill ELSE 0 END               AS balance           -- what the client owes
FROM stacked;
