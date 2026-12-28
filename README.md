# Dennis Bosire Asuma | MEARL data portfolio

[![R](https://img.shields.io/badge/analysis-R-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![Open data](https://img.shields.io/badge/data-open%20sources-20BEFF?logo=databricks&logoColor=white)](data_source.md)
[![Reproducible](https://img.shields.io/badge/workflows-reproducible-2E8B57)](scripts/)
[![GitHub Pages](https://img.shields.io/badge/live-GitHub%20Pages-222?logo=github)](https://bossire.github.io/Dennis_Portofolio/)

A public portfolio of reproducible R analyses for monitoring, evaluation, accountability, research and learning in development and humanitarian settings.

**Portfolio owner:** Dennis Bosire Asuma

**Working approach:** clean data carefully, test its quality, explain what it can support, and make the full workflow inspectable.

[View the live portfolio](https://bossire.github.io/Dennis_Portofolio/) · [Read the source note](data_source.md)

## Featured projects

### Kenya county poverty analysis

A county-level analysis of overall poverty, food poverty, extreme poverty and credit-seeking patterns using the public Kaggle **Kenya Poverty Metrics by District** dataset.

**Portfolio outputs:** [visual report](outputs/index.html) · [analysis report](outputs/analysis_report.md) · [learning brief](portfolio/learning-brief-kaggle-poverty.md) · [data-quality note](portfolio/data-quality-note-kaggle-poverty.md) · [cleaned data](data_clean/kenya_county_poverty_clean.csv)

**Reproduction:** `Rscript scripts/01_kaggle_kenya_poverty_analysis.R`

![Overall poverty headcount rate by county](outputs/01_overall_poverty_ranked.png)

### Kenya WASH access

A national trend analysis using the public Kaggle **Global WASH Access: Sanitation, Water, and Hygiene** dataset. The project documents the evidence gap clearly: the extract does not identify ASAL counties, and Kenya has no drinking-water observations in the file.

**Portfolio outputs:** [visual report](outputs/wash/index.html) · [analysis report](outputs/wash/analysis_report.md) · [learning brief](portfolio/learning-brief-kaggle-wash.md) · [data-quality note](portfolio/data-quality-note-kaggle-wash.md) · [cleaned data](data_clean/wash/kenya_wash_clean.csv)

**Reproduction:** `Rscript scripts/02_kaggle_wash_analysis.R`

![Kenya WASH service indicator trends](outputs/wash/01_kenya_wash_trends.png)

### Reproductive, Maternal, Newborn and Child Health (RMNCH) maternal mortality

A data story about maternal mortality using the public Kaggle **Maternal Mortality Dataset**. RMNCH means reproductive, maternal, newborn and child health; this specific dataset measures maternal mortality only, so it is used as one entry point for a broader RMNCH evidence discussion. The story connects Kenya’s long-run trend and wider development-group differences to practical questions about equity, access, quality and programme learning.

**Portfolio outputs:** [visual report](outputs/rmnch/index.html) · [analysis report](outputs/rmnch/analysis_report.md) · [learning brief](portfolio/learning-brief-kaggle-rmnch.md) · [data-quality note](portfolio/data-quality-note-kaggle-rmnch.md) · [cleaned data](data_clean/rmnch/rmnch_maternal_mortality_long_clean.csv)

**Reproduction:** `Rscript scripts/03_kaggle_rmnch_analysis.R`

![Kenya maternal mortality ratio compared with the SSA median](outputs/rmnch/01_kenya_vs_ssa_mmr_trend.png)

### Kenya immunization data story

A recent WHO/UNICEF open-data story about continuity through the routine immunization schedule. The project follows Kenya and selected East African countries from 2015 to 2025, using DTP1, DTP3, MCV1 and MCV2 estimates to turn coverage figures into questions about access, outreach, data quality and programme learning.

**Portfolio outputs:** [visual report](outputs/immunization/index.html) · [analysis report](outputs/immunization/analysis_report.md) · [learning brief](portfolio/learning-brief-open-immunization.md) · [data-quality note](portfolio/data-quality-note-open-immunization.md) · [cleaned data](data_clean/immunization/east_africa_wuenic_clean.csv)

**Reproduction:** `Rscript scripts/04_open_immunization_data_story.R`

![Kenya routine immunization coverage trends](outputs/immunization/01_kenya_immunization_trends.png)

## What every project contains

- Public source files or documented API download instructions
- Base-R cleaning and transformation code
- Explicit quality checks for duplicates, missingness, ranges and scope
- Reproducible tables and visualisations
- A short development or humanitarian learning brief
- A data-quality note that records limitations and interpretation boundaries

## Reproduce locally

Clone the repository, install R, then run the project script from the repository root:

```bash
Rscript scripts/01_kaggle_kenya_poverty_analysis.R
Rscript scripts/02_kaggle_wash_analysis.R
Rscript scripts/03_kaggle_rmnch_analysis.R
Rscript scripts/04_open_immunization_data_story.R
```

The workflows use base R. They read the raw public files stored under `data_raw/` and write cleaned data, quality checks, reports and PNG visualisations to the repository.

## Data and privacy statement

This repository uses public open data only. It contains no private organisational data, beneficiary information or personally identifiable data. The provenance and scope of each source are documented in [`data_source.md`](data_source.md).

## Contact and professional focus

Dennis is building practical evidence skills for MEARL, data analysis, data quality and learning roles in the development and humanitarian sector.
