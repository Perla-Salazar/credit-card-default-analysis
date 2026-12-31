# Who should a bank call first?

**Credit card default analysis with SQL and Python · 30,000 clients**

**Short answer:** rank clients by *expected loss*, which is the chance of default times the balance they owe, and start at the top. With 3,000 calls, that list reaches **59% of the money about to default**. Calling the biggest balances first reaches 44%.

![Share of the money at risk covered with 3,000 calls: highest expected loss 59%, biggest balance 44%, most months late 43%, random order 10%](figures/money_covered_by_rule.png)

## The problem

A bank has 30,000 credit card clients. More than one in five (22%) default the next month, and they owe 21% of the total balance. The bank cannot call everybody, so the order of the list decides how much of that money it reaches in time.

## What the data says

1. **Being late today matters.** 34% of the clients marked one month late default. From two months on, it is 70%.
2. **Being up to date is not the same as being safe.** 3,251 clients look healthy in September, but they were late between April and August, and 27% of them default. That is more than twice the rate of clients who were never late (12%).
3. **A late-payments report is not enough.** More than a third of the best 3,000 calls (1,126) are clients who are up to date today.

![Default rate by risk tier: two or more months late 70%, one month late 34%, up to date but late before 27%, never late 12%](figures/default_rate_by_tier.png)

## What the bank should do

1. **Call by expected loss**, not by size and not by delay. Start with the first 3,000 clients.
2. **Add a "late before" flag** to the monthly risk report.
3. **Run a pilot before scaling.** This data shows who defaults, not whether a call prevents it. Split the 3,000 at random and call only half: a test that size can detect a drop of about 5 points in the default rate.

## How it works

[`analysis.ipynb`](analysis.ipynb) runs the whole project step by step. Each question is one SQL file:

| File | Question | SQL used |
|---|---|---|
| [`step1_create_tables`](sql/step1_create_tables.sql) | How do we turn one wide sheet into two tidy tables? | `CREATE TABLE`, `UNION ALL`, `CASE` |
| [`step2a_check_data`](sql/step2a_check_data.sql) | Is anything repeated or missing? | `COUNT(DISTINCT)`, conditional `SUM` |
| [`step2b_check_delay_codes`](sql/step2b_check_delay_codes.sql) | Can the delay codes be trusted? | `LAG`, `PARTITION BY` |
| [`step3_portfolio_overview`](sql/step3_portfolio_overview.sql) | How big is the problem? | `JOIN`, weighted totals |
| [`step4_late_today`](sql/step4_late_today.sql) | Does being late today matter? | `CASE`, `GROUP BY` |
| [`step5_late_before`](sql/step5_late_before.sql) | And being late before? | Two CTEs and two `JOIN`s |
| [`step6a_create_risk_tiers`](sql/step6a_create_risk_tiers.sql) | Which risk tier is each client in? | `CREATE VIEW`, pivot with `MAX(CASE)` |
| [`step6b_tier_summary`](sql/step6b_tier_summary.sql) | How do the tiers compare? | Window totals with `OVER ()` |
| [`step7_who_to_call_first`](sql/step7_who_to_call_first.sql) | Who goes first? | `ROW_NUMBER`, running `SUM` |

## How solid is it?

- **It is not luck.** The margins of error are below 2 points and the tiers are at least 7 points apart.
- **It works with unseen clients.** With the rates learned from half of the clients and tested on the other half, the first 10% of calls reaches 61% of the money at risk, against 45% for the biggest balances.
- **The data was questioned first.** In September, 37% of the clients marked "two months late" were not late the month before, so the codes are not an exact count of months. They are used as levels of severity, and past delays only as yes or no.

## Limits

- The data is from Taiwan in 2005. The method travels; the percentages do not.
- Every client in a tier gets the same chance of default. A model could separate them better, but it would be harder to explain.
- Sex, age, education and marital status are in the file and were left out on purpose, for fairness.

## Run it

- **In the browser:** open [the notebook in Google Colab](https://colab.research.google.com/github/Perla-Salazar/credit-card-default-analysis/blob/main/analysis.ipynb) and choose *Runtime → Run all*.
- **On your computer:** run `pip install -r requirements.txt` and then `jupyter notebook analysis.ipynb`.

## Data and credits

Data: Yeh, I. (2009). *Default of Credit Card Clients* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C55S3H. License [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Definitions and changes are in [`data/README.md`](data/README.md).

Author: Perla Salazar, Actuarial Science, UNAM.

Built with AI assistance (Claude) for the code and the first draft. Every number on this page comes from running the notebook.
