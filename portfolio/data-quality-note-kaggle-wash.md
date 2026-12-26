# Data-quality note: Kaggle WASH access dataset

## Provenance

- **Kaggle dataset:** [Global WASH Access: Sanitation, Water, and Hygiene](https://www.kaggle.com/datasets/shreyasur965/clean-water-and-sanitation)
- **Source file:** `clean_water_and_sanitation.csv`
- **Licence shown on Kaggle:** CC0: Public Domain
- **Companion file:** `clean_water_and_sanitation_column_descriptors.txt`
- **Download date:** 26 December 2026

## Structure checks

The raw file contains 4,769 rows and six columns: entity, code, year and three percentage indicators. The Kenya subset contains 23 annual rows covering 2000–2022. There are no duplicate Kenya code-year rows.

## Cleaning decisions

The pipeline reads the Kaggle CSV with blank strings converted to missing values. It trims entity and code text, converts year to integer, converts indicator fields to numeric, and filters Kenya using `Entity == "Kenya"` and `Code == "KEN"`.

The regional observation `Africa (WHO)` remains in the raw data and is used only for a same-dataset comparison in the final observed year. It is not merged into the Kenya analytical table.

## Missingness and range checks

Kenya has zero missing sanitation values and zero values outside the 0–100 percentage range. The drinking-water field is missing for all 23 Kenya rows. Basic-hygiene access is missing for 11 rows, with observations from 2011 onward. The pipeline records these results in `outputs/wash/data_quality_checks.csv`.

The drinking-water blanks are retained as missing. They are not converted to zero or imputed because the Kaggle data does not provide a defensible basis for doing so.

## Interpretation limits

The dataset is country and aggregate level. It does not identify ASAL counties, livelihood zones, rural or urban differences within Kenya, service reliability, water quality, affordability, distance, functionality or population groups. The project uses “ASAL” as the programme question, not as a geographic variable available in the source data.

The results are descriptive. They can support learning questions and evidence-gap discussions, but they do not establish causal effects or replace a current needs assessment.
