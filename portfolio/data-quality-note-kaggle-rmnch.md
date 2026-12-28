# Data-quality note: Kaggle maternal mortality dataset

## Provenance

- **Kaggle dataset:** [Maternal Mortality Dataset](https://www.kaggle.com/datasets/iamsouravbanerjee/maternal-mortality-dataset)
- **Source file:** `Maternal Mortality.csv`
- **Licence shown on Kaggle:** Other, with the description stating Creative Commons Attribution 3.0 IGO
- **Download date:** 28 December 2026

## Structure checks

The raw file contains 195 rows and 39 columns. It has seven metadata fields and 32 annual maternal mortality ratio columns covering 1990–2021. The cleaning pipeline reshapes the annual columns into 6,240 country-year rows. There are 195 unique ISO3 codes and zero duplicate ISO3-year rows.

## Cleaning decisions

The pipeline trims text metadata, converts the HDI rank and annual indicators to numeric values, converts blank cells to missing values, and reshapes the wide annual fields into a long analytical table.

The UNDP regional code is preserved as supplied. The analysis uses the codes as broad comparison groups: SSA, SA, EAP, LAC, AS and ECA. It does not add a separate geographic classification.

## Missingness and range checks

The long table contains 352 missing maternal mortality values and 1,408 missing region values. It contains zero negative maternal mortality values and no missing country names. Missing values are retained. They are not imputed because the source does not provide a defensible basis for filling them.

## Interpretation limits

The dataset is country or territory level. RMNCH means reproductive, maternal, newborn and child health; maternal mortality ratio is one outcome indicator and not a complete RMNCH service-quality measure. The data does not show reproductive, newborn or child-health outcomes, causes, programme exposure, subnational differences, uncertainty intervals, denominator quality, reporting completeness or the experiences of different population groups.

Group medians are descriptive comparisons. They do not establish causality, rank programme performance, or replace a current national or subnational needs assessment.
