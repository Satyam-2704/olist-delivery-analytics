# Olist Delivery Performance & Customer Experience

An analysis of **99,441 historical Brazilian e-commerce orders** examining missed delivery promises, customer reviews, regional differences, and seller-associated outcomes.

**Main result:** 6,534 of 96,470 eligible delivered orders arrived late (**6.77%**). Late orders had a median delay of **7 calendar days**. The analysis identifies where to investigate delivery problems without claiming that delays alone caused poor reviews or that sellers were responsible.

## Explore the project

- [View the interactive Tableau Public dashboard](https://public.tableau.com/app/profile/satyam.sinha1026/viz/olist_delivery_dashboard_17969727715700/DeliveryOverview)
- [Analysis notebook with outputs](notebooks/01_data_understanding.ipynb)
- [Seven SQL examples](sql/)
- [Downloadable Tableau workbook](dashboards/olist_delivery_dashboard_fixed.twbx) — download the file and open it in Tableau Public/Desktop. GitHub does not render the interactive dashboard.
- [Dataset: Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dashboard is published on Tableau Public. The live version currently retains the original KPI title layout; the downloadable workbook includes later KPI sizing adjustments.

## Key findings

| Finding | Result | Interpretation |
|---|---|---|
| Delivery reliability | 6,534 / 96,470 eligible orders were late (6.77%) | Denominator excludes orders that cannot be assessed for lateness |
| Delay severity | Median 7 days; 95th percentile 31 days among late orders | A minority experience substantial delays |
| Customer reviews | Mean score 4.29 on time vs. 2.27 late | Association, not a causal estimate |
| Regional impact | RJ: 1,495 late orders, 12.11% late rate, 22.88% of all late orders | Combines high affected volume with an elevated rate |
| Regional frequency | MA: 17.43% across 717 eligible orders | Highest late rate among states with at least 500 eligible orders |
| Monthly concentration | Nov 2017, Feb 2018, and Mar 2018 account for 48.3% of late orders | Investigate particular purchase-month cohorts |
| Seller coverage | 95,195 eligible single-seller orders; 1,275 eligible multi-seller orders excluded | Avoid attributing one order's outcome to several sellers |

RJ's late rate reached **34.49% for March 2018 purchases**, then fell to **4.83% in April**. Its overall rate should not be interpreted as a constant regional pattern.

### Review timing matters

For the 8–14-day and 15+-day delay groups, **96.06% and 98.58%** of selected reviews were answered before delivery. These ratings often reflect feedback while the order was still outstanding.

Restricting to reviews answered at or after delivery still showed lower mean ratings for late groups, but the two longest-delay groups contained only **57 and 19 reviews**. The restricted comparison is selective and has small samples; it does not remove confounding.

## Tools and their roles

| Tool | Role |
|---|---|
| Python / pandas / Jupyter | Data inspection, cleaning, validation, exploratory analysis, CSV exports |
| DuckDB / SQL | Reproduce selected results; practise joins, CTEs, conditional aggregation, and window functions |
| Tableau Public | KPI cards, monthly trends, state comparisons, review analysis, and an interactive state filter |

SQL uses the Python-prepared data and eligibility flags. Agreement verifies aggregation consistency; it is not an independent validation of the original cleaning rules. No machine-learning model is used.

## Methodology

- **Grain:** one row per order in the main analytical table.
- **Eligibility:** delivered status, non-missing actual and estimated delivery timestamps, and actual delivery not earlier than purchase.
- **Lateness:** actual delivery calendar date exceeds the estimated calendar date. Delivery on the promised day is on time.
- **Missing values:** ineligible orders keep a missing lateness flag; missing reviews are not replaced with zero.
- **Reviews:** keep the latest answered review per order, using review ID as a deterministic timestamp tie-breaker.
- **Joins:** validate order/review and customer joins to prevent row multiplication. Collapse item records to distinct order–seller relationships.
- **Delivery stages:** require purchase, carrier-handoff, and delivery timestamps in chronological order. This excludes 189 otherwise eligible orders from stage analysis only.
- **Ranking thresholds:** 500 eligible orders per state; 100 per seller; 100 per state-month in the SP/RJ comparison. These are exploratory thresholds, not guarantees of statistical significance.
- **Seller analysis:** only single-seller orders. Associated lateness does not establish seller fault.
- **Time comparisons:** group by purchase month. The dashboard trend covers Jan 2017–Aug 2018; the KPI cards and other charts use the full dataset, subject to the selected state filter.

## Dashboard

The packaged workbook includes:

- Eligible Orders, Late Orders, and Late Delivery Rate cards
- Monthly late-delivery trend
- State late-rate ranking with a 500-order minimum
- Average review score by delay group
- Customer-state filter applied across the six sheets

For a state below the 500-order threshold, the state ranking can be empty even while its KPI cards and other charts have data.

Validation targets:

| State selection | Eligible orders | Late orders | Late rate |
|---|---:|---:|---:|
| All | 96,470 | 6,534 | 6.77% |
| RJ | 12,350 | 1,495 | 12.11% |

The `.twbx` contains an embedded data extract. Raw CSVs, generated CSVs, local DuckDB databases, and the Python environment are excluded from Git separately.

## Run locally

Use Python 3.11+ and Git. Clone the repository:

```bash
git clone https://github.com/Satyam-2704/olist-delivery-analytics.git
cd olist-delivery-analytics
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m jupyterlab
```

Download the source dataset and extract these original files directly into `data/raw/`:

- `olist_orders_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_order_reviews_dataset.csv`
- `olist_order_items_dataset.csv`

Open `notebooks/01_data_understanding.ipynb` and run cells from top to bottom. Launch Jupyter from the repository root; the notebook also supports a working directory of `notebooks/`.

The notebook exports CSVs to `data/processed/`, validates a reload, and creates `olist_analytics.duckdb` with the `orders` and `order_items` tables.

**Export-cell note:** the final SQL-saving cell currently assumes the repository is at `~/olist-delivery-analytics`. If you cloned elsewhere, change its assignment to `sql_dir = root / "sql"` before running that cell.

After the notebook creates the tables, a saved query can be run from its existing connection:

```python
query = (root / "sql" / "01_delivery_kpi.sql").read_text(encoding="utf-8")
con.execute(query).df()
```

The SQL files depend on those prepared tables; they do not independently import or clean the raw dataset.

### SQL index

| File | Purpose |
|---|---|
| `01_delivery_kpi.sql` | Overall eligible count, late count, and late rate |
| `02_state_ranking.sql` | State late rates with minimum volume |
| `03_state_contribution.sql` | Share of all late orders using a window total |
| `04_reviews_by_delay.sql` | Review scores and low-rating shares by delay group |
| `05_monthly_changes.sql` | Monthly rate changes using `LAG()` |
| `06_seller_ranking.sql` | Single-seller rankings using an inner join |
| `07_seller_coverage.sql` | Mapping coverage using a left join |

## Validation and limitations

Notebook checks cover unique order IDs, preserved order counts, missing lateness flags, valid review scores, reconciliation of state/month/seller totals, and CSV reload consistency. Selected SQL outputs were compared with Python results. Dashboard KPI and RJ-filter values were checked locally during development.

Dependencies are currently unpinned, and there is no automated CI or independently verified clean-environment rerun. A saved output is not a guarantee that a fresh environment will reproduce it without setup.

Results describe a historical, observational Brazilian dataset. Destination, product mix, sellers, purchase timing, and delivery promises may differ across groups. Review nonresponse and review timing can affect comparisons.

## Recommended follow-up

1. Investigate RJ-bound orders purchased in Nov 2017–Mar 2018 by route, seller, and product mix.
2. Examine orders with long transit times and missed promises rather than extending every customer's delivery window.
3. Review both seller-associated late counts and rates, adjusting for destination and period before assigning responsibility.

These are investigation priorities, not interventions tested by this project. No revenue increase, cost saving, or operational improvement is claimed.

## Attribution

Data: **Olist**, [Brazilian E-Commerce Public Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). Consult the source page for license and reuse conditions.
