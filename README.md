# Kenya poverty analysis — reproducible R portfolio

This project analyses county-level poverty and credit-access metrics for Kenya using **only the public Kaggle dataset** [Kenya Poverty Metrics by District](https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district).

The project is designed as a transparent data-analysis portfolio: anyone can inspect the raw files, read the cleaning decisions, run the R script and reproduce the tables, findings and visualisations.

## Project question

How do overall poverty, food poverty, extreme poverty and credit-seeking patterns vary across Kenyan counties in the Kaggle dataset, and what should a development or MEARL team consider when using these indicators for prioritisation?

## Outputs

- [Analysis report](outputs/analysis_report.md)
- [HTML visual report](outputs/index.html)
- [Learning brief](portfolio/learning-brief-kaggle-poverty.md)
- [Data-quality note](portfolio/data-quality-note-kaggle-poverty.md)
- [Data-quality checks](outputs/data_quality_checks.csv)
- [Cleaned county-level data](data_clean/kenya_county_poverty_clean.csv)
- [R analysis script](scripts/01_kaggle_kenya_poverty_analysis.R)
- [Data-source and provenance note](data_source.md)
- [LinkedIn post: Kenya poverty analysis](outputs/linkedin-post-kenya-poverty-analysis.md)

## Reproduce the project

From the repository root, run:

```bash
Rscript scripts/01_kaggle_kenya_poverty_analysis.R
```

The script uses base R only. It reads the four CSV files in `data_raw/`, removes non-county aggregate rows, standardises numeric fields, joins the poverty and credit tables, runs quality checks, writes a cleaned dataset and produces the report tables and PNG visualisations in `outputs/`.

## Data-quality approach

The pipeline checks the number of county records, duplicate county rows and missing values after the join. It also documents the decision to exclude national, residence-type and household-head aggregates from a county-level analysis.

## Interpretation

The analysis is descriptive. It does not establish causality, measure current conditions or replace a current needs assessment. The project treats county rankings as a starting point for programme questions, not as a complete targeting decision.

## Public-data and privacy statement

This repository contains no private organisational information, beneficiary information or personally identifiable data. The analysis is based only on the Kaggle files listed in [`data_source.md`](data_source.md).

## WASH project

The first thematic project analyses Kenya WASH access using only the public Kaggle [Global WASH Access: Sanitation, Water, and Hygiene](https://www.kaggle.com/datasets/shreyasur965/clean-water-and-sanitation) dataset.

- [WASH visual report](outputs/wash/index.html)
- [WASH analysis report](outputs/wash/analysis_report.md)
- [WASH learning brief](portfolio/learning-brief-kaggle-wash.md)
- [WASH data-quality note](portfolio/data-quality-note-kaggle-wash.md)
- [WASH quality checks](outputs/wash/data_quality_checks.csv)
- [WASH cleaned Kenya data](data_clean/wash/kenya_wash_clean.csv)
- [WASH R analysis script](scripts/02_kaggle_wash_analysis.R)
- [WASH LinkedIn post draft](outputs/linkedin-post-kaggle-wash.md)

The WASH source is national and regional rather than subnational. The project documents that it cannot identify ASAL counties or support direct geographic targeting without an authorised subnational source.
