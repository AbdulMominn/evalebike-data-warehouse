# EvaleBike Data Warehouse

A data warehouse project for modeling e-bike ride activity with Spark, Delta Lake and dimensional tables.

## Overview

The notebooks prepare ride data, build dimensions and create ride activity facts. The project includes weather retrieval and SQL definitions for a relational warehouse schema.

## Technology stack

- Python and PySpark
- Delta Lake
- Pandas
- PostgreSQL
- Jupyter notebooks
- Docker Compose

## Data model

The SQL schema defines time, user, weather, station and vehicle dimensions alongside a ride fact table. The notebooks include Type 1 dimension updates and Type 2 customer history handling.

## Local setup

### Prerequisites

- Python and a virtual environment
- A Java runtime compatible with the project's Spark version
- Docker with Docker Compose if using the local PostgreSQL service

From the repository root

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
pip install jupyter
docker compose -f Task4/docker-compose.yml up -d
```

Review `Task4/Dimension/config.ini` and `ConnectionConfig.py` for the expected connection profiles. Configure your local environment securely before running notebooks.

## Workflow

Start Jupyter from the repository root

```bash
jupyter notebook
```

The notebooks are in `Task4/Dimension/`. Review their paths and connection settings, then follow the data dependencies

1. Prepare ride data with `prepareRideData.ipynb`.
2. Retrieve weather data with `WeatherApiRetrieval.ipynb`.
3. Build the time, station, vehicle and customer dimensions.
4. Review the incremental customer notebook for Type 2 updates.
5. Build ride activity facts with `fact_RideActivity.ipynb`.

The notebooks can write warehouse files and database records. Use a local environment intended for experimentation.

## Project structure

```text
Task4/
  Dimension/        Spark notebooks and connection helpers
  SqlQueries/       Warehouse schema
  docker-compose.yml Local database service
requirements.txt    Python dependencies
```
