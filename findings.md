# Telecom Customer Churn Analysis: Key Findings

**Data:** Telco Customer Churn sample dataset (Kaggle, IBM sample data): 7,043 customers, 21 columns.
**Tools:** PostgreSQL 18, SQL, Tableau Public, Git.
**Dashboard:** [View on Tableau Public](https://public.tableau.com/views/TelecomCustomerChurnAnalysis_17985535443840/ChurnDashboard)
**Method:** ELT. The raw CSV was loaded unchanged into a `raw` schema, then cleaned with SQL into a typed `clean` schema. All analysis queries run on the clean table.

## Headline

**26.5% of customers churned (1,869 of 7,043).** Churn is concentrated in a small set of customer groups: month-to-month contracts, new customers, fibre optic internet and electronic check payers. One segment combining three of these risk factors loses 60% of its customers.

## 1. Contract type is the strongest signal

| Contract | Customers | Churn rate |
|---|---|---|
| Month-to-month | 3,875 | **42.7%** |
| One year | 1,473 | 11.3% |
| Two year | 1,695 | **2.8%** |

Roughly 89% of all customers who left were on month-to-month plans (about 1,655 of 1,869, calculated from the rounded rate).

## 2. The first year is the riskiest

| Tenure | Customers | Churn rate |
|---|---|---|
| 0 to 12 months | 2,186 | **47.4%** |
| 13 to 24 months | 1,024 | 28.7% |
| 25 to 48 months | 1,594 | 20.4% |
| 49 to 72 months | 2,239 | **9.5%** |

Churn falls steadily the longer a customer stays.

## 3. Fibre optic customers churn at more than twice the DSL rate

| Internet service | Customers | Churn rate |
|---|---|---|
| Fibre optic | 3,096 | **41.9%** |
| DSL | 2,421 | 19.0% |
| No internet service | 1,526 | 7.4% |

## 4. Electronic check payers are the most likely to leave

| Payment method | Customers | Churn rate |
|---|---|---|
| Electronic check | 2,365 | **45.3%** |
| Mailed check | 1,612 | 19.1% |
| Bank transfer (automatic) | 1,544 | 16.7% |
| Credit card (automatic) | 1,522 | 15.2% |

Customers on automatic payment methods churn at about a third of the electronic-check rate.

## 5. Higher monthly charges go with higher churn

| Monthly charge | Customers | Churn rate |
|---|---|---|
| Under 35 | 1,731 | 10.9% |
| 35 to 70 | 1,721 | 23.6% |
| 70 to 90 | 1,847 | **38.0%** |
| 90 and over | 1,744 | 32.9% |

## 6. Tech support is associated with much lower churn

Among customers with internet service:

| Tech support | Customers | Churn rate |
|---|---|---|
| No | 3,473 | **41.6%** |
| Yes | 2,044 | 15.2% |

## 7. A high-risk segment drives a large share of churn

Customers who are **month-to-month, on fibre optic and paying by electronic check**:

- **1,307 customers** (about 19% of all customers)
- **60.4% churn rate**
- Roughly 790 of these customers left, which is about 42% of all churn (calculated from the rounded rate).

## 8. Senior citizens churn more

| Group | Customers | Churn rate |
|---|---|---|
| Senior citizens | 1,142 | **41.7%** |
| Others | 5,901 | 23.6% |

## 9. Revenue at risk

Customers who churned accounted for **30.5% of total monthly charges** (139,131 of 456,117). The dataset does not state a currency, so values are shown as monthly charges only.

## Recommendations

1. **Move month-to-month customers onto longer contracts.** Offer discounts or perks for one- and two-year plans, since two-year customers almost never churn (2.8%).
2. **Focus retention on the first 12 months.** Use onboarding checks and early-life support, because nearly half of new customers leave within the first year.
3. **Target the high-risk segment.** Month-to-month fibre customers paying by electronic check are the best place to test retention offers.
4. **Encourage automatic payments.** Offer a small incentive to switch from electronic check to bank transfer or card.
5. **Test bundling tech support**, especially for fibre customers, and measure whether churn improves.
6. **Review fibre pricing and service quality.** Fibre customers churn much more than DSL customers and pay higher charges. Find out which of price or service is driving this.

## Limitations and data notes

- **These are associations, not proven causes.** The data cannot show why customers leave. Fibre customers pay more, and tech support customers may differ in other ways, so a controlled test would be needed to confirm any effect.
- **11 customers have a blank `total_charges` value.** All 11 have a tenure of 0 months, meaning they had not yet been billed. These were set to NULL rather than guessed, and no other missing values were found.
- **No duplicate customers.** The primary key on `customer_id` was added without errors.
- **Sample dataset.** This is a published sample dataset, so the findings demonstrate the method rather than describing a real company.
- **Percentages are rounded to one decimal place.** Derived figures (such as the 89% and 42% shares) are approximate.

## Project structure

```
telecom-churn-analysis/
  data/       raw CSV (not committed)
  sql/        01_create_raw_table.sql, 02_load_raw.sql, 03_clean_table.sql,
              04_analysis_queries.sql, 05_export_csv.sql
  exports/    churn_customers.csv for Tableau
  tableau/    dashboard workbook
  findings.md this document
```
