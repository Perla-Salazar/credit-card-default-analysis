# About the data

**Source.** Yeh, I. (2009). *Default of Credit Card Clients* [Dataset]. UCI Machine Learning Repository.
https://doi.org/10.24432/C55S3H

**License.** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/): free to share and adapt with credit to the author.

**Changes.** The original Excel file was saved as CSV and its extra title row was removed. No value was changed.

**What it holds.** 30,000 credit card clients in Taiwan, April to September 2005. Amounts are in New Taiwan dollars (NT$).

## Columns used here

| Raw column | Name in this project | Meaning |
|---|---|---|
| `ID` | `client_id` | One number per client |
| `LIMIT_BAL` | `credit_limit` | Credit line |
| `PAY_0`, `PAY_2` … `PAY_6` | `status_code`, `months_late` | Payment status in September, August … April. There is no `PAY_1` in the file |
| `BILL_AMT1` … `BILL_AMT6` | `balance` | Bill in September … April. Negative bills (credit in the client's favor) count as 0 |
| `default payment next month` | `defaulted` | 1 = defaulted the next month, 0 = did not |

## Payment status codes

| Code | Meaning in the official description | Treated here as |
|---|---|---|
| -1 | Paid on time | Not late |
| 1 to 8 | Months late | Late |
| 0 and -2 | **Not explained** | Not late |

Codes 0 and -2 count as "not late" because those clients default even less than the ones marked as paid on time (step 2 of the notebook).

**The codes are not an exact count of months.** In September, 37% of the clients marked "two months late" were not late the month before. This project reads the codes as levels of severity, and uses past delays only as yes or no.

## Columns left out on purpose

The file also has sex, education, marital status and age. Using them to decide how to treat a client raises fairness and legal concerns, and payment behavior is enough to rank risk.
