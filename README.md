# Olist Marketplace Lakehouse

A Medallion lakehouse (Bronze → Silver → Gold) on Databricks for the Brazilian E-Commerce dataset by Olist. Gold tables are served to PostgreSQL for dashboarding.

## Architecture

![Architecture](docs/architecture.png)

**Stack:** Databricks (PySpark, SQL, Delta Lake), PostgreSQL (Databricks Lakebase), Power BI.

## Data model (Gold)

![ERD](docs/ERD.png)

Dimensions: `dim_customer`, `dim_product`, `dim_seller`, `dim_date`.
Facts: `fact_order_items`, `fact_payments`, `fact_reviews`.

## Repository structure

| Folder | Content |
|---|---|
| `notebooks/` | Pipeline code |
| `docs/` | Architecture, ERD, data quality report |
| `screenshots/` | Successful runs |
| `data_sample/` | First 100 rows of each source file |
| `dashboard/` | Power BI file (in progress) |

## How to run

1. Download the [Olist dataset from Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (9 CSV files).
2. In Databricks, create a volume `workspace.default.raw_files` and upload the files into a folder named `Data Engineering Project`.
3. Run the notebooks in this order:

| Order | File | What it does |
|---|---|---|
| 1 | `Bronze (1).ipynb` | Loads the CSV files into Delta tables unchanged |
| 2 | `Silver (1).ipynb` | Cleans and standardizes the data |
| 3 | `Relationship.sql` | Adds primary and foreign keys (run once) |
| 4 | `Gold.ipynb` | Builds the star schema |
| 5 | `load_postgres.ipynb` | Writes the Gold tables to PostgreSQL over JDBC |
| 6 | `quality_checks.ipynb` | Checks row counts, nulls and referential integrity; logs rejected reviews |

`data_sample.ipynb` is optional and creates the sample files.

4. Before step 5, create your own Lakebase (PostgreSQL) project with a password role, and replace the host and user in the notebook. The password is typed at run time and is never stored in the code.

## Data quality

See [docs/DATA_QUALITY.md](docs/DATA_QUALITY.md).

## Author

Hamdy Elbehery ([GitHub](https://github.com/elbeheryhamdy), [LinkedIn](https://www.linkedin.com/in/hamdy-elbehery/))
