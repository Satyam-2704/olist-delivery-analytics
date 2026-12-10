# First exploration: understand orders

Create a Python notebook at `notebooks/01_data_understanding.ipynb` using Jupyter. Run one cell at a time and explain the output in your own words.

## Load the orders table

This supports a notebook launched from the repository root or the notebooks directory.

```python
from pathlib import Path
import pandas as pd

root = Path.cwd()
if not (root / "data" / "raw").is_dir():
    root = root.parent

orders_path = root / "data" / "raw" / "olist_orders_dataset.csv"
if not orders_path.is_file():
    raise FileNotFoundError(f"Download and extract the dataset first: {orders_path}")

orders = pd.read_csv(orders_path, dtype="string")
orders.head()
```

Read IDs as strings, even when an identifier looks numeric. Date conversion will be a separate step so failed conversions can be counted.

## Inspect before cleaning

Run each expression in its own cell:

```python
orders.shape
```

```python
orders.info()
```

```python
orders.isna().sum().sort_values(ascending=False)
```

```python
orders["order_id"].isna().sum(), orders["order_id"].duplicated().sum()
```

```python
orders["order_status"].value_counts(dropna=False)
```

## Write your observations

1. What does one row represent?
2. How many rows and columns are present?
3. Is order_id complete and unique?
4. Which fields are missing most often?
5. Why might an undelivered order have no actual delivery timestamp?
6. Which timestamps would you use for delivery duration and lateness?

Do not drop rows simply because they contain missing values. First distinguish expected missingness from data-quality problems.

Next: inspect customers and reviews, check join cardinality, then parse and validate dates.
