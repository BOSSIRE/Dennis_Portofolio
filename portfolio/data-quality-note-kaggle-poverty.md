# Data-quality note: Kenya poverty metrics dataset

## Purpose

This note documents the data-quality checks and cleaning decisions used in the reproducible analysis of the Kaggle dataset [Kenya Poverty Metrics by District](https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district).

The goal is to make the transformation from raw CSV files to the analytical table easy to inspect and reproduce.

## Source files

The project uses four raw files supplied by the Kaggle dataset:

- `food_poverty_est.csv`
- `overall_poverty_est.csv`
- `hardcore_poverty_est.csv`
- `credit_access.csv`

The raw files are preserved unchanged in `data_raw/`. The cleaning and analysis code is in `scripts/01_kaggle_kenya_poverty_analysis.R`.

## Cleaning decisions

### Standardise numeric fields

The source files contain numeric values stored as text, including values with comma separators such as `14,539`. The script removes comma separators and percentage signs before converting fields to numeric values.

### Standardise column names

The source files use long display labels, including a credit variable whose header contains line breaks. The script assigns stable analytical names such as `overall_headcount_rate_pct`, `food_poverty_gap_pct` and `credit_sought_pct`.

### Define the county-level analytical unit

The analysis identifies the residence names shared across the three poverty files. It then removes aggregate rows for national totals, rural and urban residence types, and household-head categories. This prevents the county comparison from mixing geographic units with national or demographic aggregates.

### Join the tables

The overall poverty, food poverty, extreme poverty and credit tables are joined using `residence_county`. Only county names available across the poverty files are retained. The resulting table contains 47 county records.

## Quality checks and results

| Check | Result | Interpretation |
|---|---:|---|
| County records after filtering | 47 | The analytical table contains 47 county rows. |
| Unique county count | 47 | Each retained county appears once. |
| Duplicate county rows | 0 | No duplicate county rows remain after joining. |
| Missing values after joining | 0 | The joined analytical table has no missing cells. |

The machine-readable results are available in [`outputs/data_quality_checks.csv`](../outputs/data_quality_checks.csv).

## What the checks do not establish

A complete table does not prove that every source value is correct. The script checks structural quality after import and joining. It does not independently verify the survey design, field measurement, weighting, indicator definitions or original administrative records.

The project also does not infer current conditions from the 2015/16 estimates. Timeliness is a substantive limitation because poverty conditions may have changed after the survey period.

## Analytical risks

- **Aggregation risk:** national and residence-type totals could distort county comparisons if included.
- **Definition risk:** similar poverty terms may represent different measures, so the field definitions should be read before interpretation.
- **Temporal risk:** the dataset is historical and cross-sectional.
- **Causal risk:** correlations describe association and do not identify causes.
- **Coverage risk:** the Kaggle package does not provide all contextual variables needed for programme targeting.

## Preventive controls for future programme data

A programme data manager could apply the same principles by:

1. Maintaining a data dictionary for every indicator.
2. Defining the unit of analysis before collection begins.
3. Validating permitted values at the point of entry.
4. Checking duplicates and missingness before reporting.
5. Preserving raw extracts and documenting every transformation.
6. Recording data-quality issues, owners and corrective actions.
7. Protecting personal information and publishing only safe, de-identified outputs.

## Reproduce the audit

Run the following command from the repository root:

```bash
Rscript scripts/01_kaggle_kenya_poverty_analysis.R
```

The script regenerates the cleaned dataset, the quality-check table, the ranked metrics, the correlations and all three visualisations. It uses base R only.
