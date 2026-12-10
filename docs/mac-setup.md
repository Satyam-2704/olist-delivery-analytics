# Mac setup

Prerequisites: Git and Python 3.11 or later available in Terminal. Check with `git --version` and `python3 --version`. These instructions assume a fresh clone; if you already cloned the repository, open that folder and switch to the setup branch instead.

## 1. Clone the setup branch

```bash
git clone --branch project-setup https://github.com/Satyam-2704/olist-delivery-analytics.git
cd olist-delivery-analytics
```

Once this branch is merged, a normal clone of main also works.

## 2. Create an isolated Python environment

Run from the repository folder:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -c "import pandas, duckdb, matplotlib; print('Imports successful')"
```

The environment holds this project's packages separately. In each new terminal session, activate it again with `source .venv/bin/activate`.

The dependency list is intentionally minimal and currently unpinned. After confirming a working environment, record tested versions for reproducibility.

## 3. Open the project

Open VS Code, choose File > Open Folder, and select this repository. You do not need an AI extension to run the project.

Start Jupyter from the activated terminal:

```bash
python -m jupyterlab
```

Keep that terminal running while using Jupyter in your browser.

## 4. Download the data

Download the dataset ZIP from the Olist Kaggle page linked in the README. Extract the CSVs directly into `data/raw/`, not into an extra nested directory.

Start with:

- `olist_orders_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_order_reviews_dataset.csv`

Keep all other CSVs for later stages. Do not change the original files.

## 5. First milestone

Follow [first exploration](first-exploration.md). Save your notebook as `notebooks/01_data_understanding.ipynb`. The next step is understanding the data, before calculating KPIs or designing charts.
