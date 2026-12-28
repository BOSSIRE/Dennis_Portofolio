# RMNCH maternal mortality: reproducible analysis report

The Kaggle file contains 195 country or territory records, 39 columns and annual maternal mortality ratio values from 1990 to 2021.

## Findings

- Kenya's maternal mortality ratio is 728 in 1990 and 342 in 2021 in this extract.
- Kenya's 2021 value is compared with the median for countries coded to the UNDP Sub-Saharan Africa region (SSA), using the same Kaggle file.
- Regional and development-group medians show how country-level estimates are distributed across broad groupings in the dataset.
- The latest-year ranking is descriptive and should not be read as a causal evaluation of health systems or programmes.

## Use for development and humanitarian planning

The analysis can support a first evidence conversation about maternal-health inequities, trend direction and questions for RMNCH programming. It cannot explain why a country moved, identify subnational gaps, measure newborn or child outcomes directly, or substitute for a current country or county needs assessment.

## Reproduction

Run `Rscript scripts/03_kaggle_rmnch_analysis.R` from the repository root. The script uses base R and the Kaggle CSV stored in `data_raw/rmnch/`.
