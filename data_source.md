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

## WASH project source

**Global WASH Access: Sanitation, Water, and Hygiene**

Kaggle page: <https://www.kaggle.com/datasets/shreyasur965/clean-water-and-sanitation>

Kaggle dataset reference: `shreyasur965/clean-water-and-sanitation`

The WASH project uses the distributed `clean_water_and_sanitation.csv` and `clean_water_and_sanitation_column_descriptors.txt` files. The Kaggle page lists the licence as **CC0: Public Domain**. The raw files are preserved unchanged in `data_raw/wash/`; the base-R pipeline is `scripts/02_kaggle_wash_analysis.R` and the project outputs are under `data_clean/wash/` and `outputs/wash/`.

The source is national and regional rather than subnational. The project therefore does not claim to measure ASAL counties and records that limitation in its learning brief and data-quality note.

## RMNCH project source

**Maternal Mortality Dataset**

Kaggle page: <https://www.kaggle.com/datasets/iamsouravbanerjee/maternal-mortality-dataset>

Kaggle dataset reference: `iamsouravbanerjee/maternal-mortality-dataset`

RMNCH means reproductive, maternal, newborn and child health. The RMNCH project uses the distributed `Maternal Mortality.csv` file as a maternal-mortality component of that wider agenda. The Kaggle description states that the source falls under the Creative Commons Attribution 3.0 IGO licence and lists the licence as other, specified in the description. The raw file is preserved unchanged in `data_raw/rmnch/`; the base-R pipeline is `scripts/03_kaggle_rmnch_analysis.R` and project outputs are under `data_clean/rmnch/` and `outputs/rmnch/`.

The source contains country or territory metadata and maternal mortality ratio values from 1990 to 2021. It does not provide subnational RMNCH outcomes or direct reproductive, newborn and child-health indicators.
