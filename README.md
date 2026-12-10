# E-commerce Delivery Performance & Customer Experience Analysis

An in-progress portfolio project using the public Olist dataset to investigate delivery delays and their association with customer reviews.

## Business questions

1. What share of eligible delivered orders arrive after the estimated delivery date?
2. Which customer states and sellers account for the most late orders?
3. How much time elapses before carrier handoff and during transit?
4. How do review scores differ between on-time and late orders?
5. Which areas merit further investigation based on order volume and delay rate?

## Stack

Python/pandas for inspection and cleaning, DuckDB for SQL, Jupyter for exploration, and Tableau Public for the planned dashboard.

## Start here

Follow [Mac setup](docs/mac-setup.md), then [the first exploration](docs/first-exploration.md).

## Planned deliverables

- Data dictionary and data-quality report
- Documented SQL analyses
- Dashboard with clearly defined metrics
- Business recommendations and limitations

## Analysis rules

- Define each table's grain (what one row represents) before joining.
- Calculate delivery metrics at one row per order. Aggregate item, payment, and review tables deliberately before joining; do not multiply orders.
- Define late delivery by calendar date: actual delivery date is later than the estimated date. A delivery on the promised day is on time.
- Restrict late-rate denominators to delivered orders with both required dates. Report excluded rows and inconsistent dates separately.
- Compare rates alongside eligible order counts. Choose and document a minimum sample size before ranking sellers.
- Orders can include multiple sellers; document attribution and do not interpret an order-level delay as proof of seller fault.
- Review timing and multiple reviews require inspection before customer-experience comparisons.
- Report associations, not causal effects. Findings from this historical Brazilian dataset are not claims about today's Indian market.

## Data

Source: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

Download the original files and place the extracted CSVs in `data/raw/`. Keep source files unchanged and follow the dataset's license and attribution requirements. Data files and local databases are excluded from Git.

## Status

Project setup only. Data has not yet been downloaded, inspected, or analyzed. No findings or business impact are claimed.
