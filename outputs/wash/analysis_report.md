# Kenya WASH access: reproducible analysis report

The Kaggle file contains 4769 rows and 6 columns. The Kenya subset contains 23 annual rows from 2000 to 2022.

## Findings

- Safely managed drinking-water access has no Kenya observations in this Kaggle extract, so no Kenya change is calculated.
- Safely managed sanitation changed by 7.0 percentage points over the same observed period.
- Basic hygiene facility coverage changed by 0.5 percentage points over the observed period.
- The final chart reports missingness directly because early years do not contain every indicator.

## Use for development and humanitarian planning

The series can support a first-pass discussion of service gaps, monitoring questions and trend direction. It cannot identify ASAL counties because the Kaggle file is national and regional rather than subnational. Programme teams should pair this portfolio exercise with an authorised, current county-level needs assessment before targeting resources.

## Reproduction

Run `Rscript scripts/02_kaggle_wash_analysis.R` from the repository root. The script uses only base R and the Kaggle CSV stored in `data_raw/wash/`.
