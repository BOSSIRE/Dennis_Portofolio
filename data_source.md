# Data source and provenance

## Dataset

**Kenya Poverty Metrics by District**

Kaggle page: <https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district>

Kaggle dataset reference: `doyouevendata/kenya-poverty-metrics-by-district`

The Kaggle description identifies the data as 2015/16 Kenya Integrated Household Budget Survey metrics and describes food, overall and hardcore/extreme poverty measures by district. The dataset also contains a credit-access file.

## Files used

The analysis uses all four CSV files distributed in the Kaggle dataset:

- `food_poverty_est.csv`
- `overall_poverty_est.csv`
- `hardcore_poverty_est.csv`
- `credit_access.csv`

The files are preserved unchanged in `data_raw/`. The analysis script creates the cleaned derivative in `data_clean/`.

## Scope rule

Only the Kaggle dataset is used. No private organisational data, external dataset, or additional source is joined to the analysis.

The analysis retains county names shared across the three poverty files and removes national, residence-type and household-head aggregate rows. This produces a county-level analytical table.

## Reproduction

Run this command from the project root:

```bash
Rscript scripts/01_kaggle_kenya_poverty_analysis.R
```

The script uses base R and records quality checks in `outputs/data_quality_checks.csv`.

## Licence and reuse

The Kaggle page lists the dataset licence as **Other (specified in description)**. Anyone reusing the data should review the current Kaggle page and its dataset terms before redistribution or commercial use. This repository provides the source link and does not claim ownership of the underlying data.

## Date of access

The dataset was downloaded from Kaggle on 26 December 2026 for this reproducible portfolio project.
