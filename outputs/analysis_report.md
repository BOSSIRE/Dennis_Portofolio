# Kenya county poverty analysis

## Scope and source

This report uses only the four CSV files from the Kaggle dataset [Kenya Poverty Metrics by District](https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district). The dataset describes 2015/16 Kenya Integrated Household Budget Survey metrics as presented on Kaggle.

The analysis keeps county-level observations shared across the poverty files and removes national, residence-type and household-head aggregates. No outside data is joined to the analysis.

## Cleaning and quality checks

The cleaning pipeline produced 47 county records. It found 0 duplicate county rows and 0 missing values after the county-level join.

The full cleaning logic is in `scripts/01_kaggle_kenya_poverty_analysis.R`. The cleaned file and quality-check output are stored in `data_clean/` and `outputs/`.

## Findings

The mean overall poverty headcount rate across the analysed counties is **40.6%**. The corresponding mean food-poverty rate is **35.4%**, and the mean extreme-poverty headcount rate is **10.6%**.

The five counties with the highest overall poverty headcount rates are:
- Turkana: 79.4%
- Mandera: 77.6%
- Samburu: 75.8%
- Busia: 69.3%
- Garissa: 65.5%

The five counties with the lowest overall poverty headcount rates are:
- Nairobi City: 16.7%
- Nyeri: 19.3%
- Meru: 19.4%
- Kirinyaga: 20.0%
- Narok: 22.6%

Overall and food poverty have a Pearson correlation of **0.91**, showing that counties with higher overall poverty also tend to have higher food poverty in this dataset.

The correlation between overall poverty and the share of households that sought credit is **-0.41**. This is an association, not evidence that credit-seeking causes poverty or reduces it.

Across the county records, an average of **33.1%** of households sought credit. The credit-access measure should be read alongside poverty levels because the dataset does not identify loan purpose, loan terms, outcomes or household-level pathways.

## Development and MEARL implications

1. **Prioritise by need, then investigate locally.** County rankings can support initial targeting discussions, but programme teams should validate the reasons behind differences through local assessment and community engagement.
2. **Track food and extreme poverty separately.** A single overall poverty rate can hide differences in depth and severity. Using several measures produces a more useful monitoring picture.
3. **Treat access to finance as a monitoring question.** The credit variables describe seeking and access, not whether borrowing improved resilience. A follow-up evaluation would need outcomes such as income stability, food consumption, debt burden or recovery after shocks.
4. **Document the decision pathway.** A reproducible analysis becomes MEARL evidence when the team records which finding led to which decision, who owned the action and how implementation was reviewed.

## Limitations

The dataset is a cross-sectional set of 2015/16 estimates. It cannot show trends over time or establish causal relationships. County labels and measures are used exactly as supplied in the Kaggle files after documented cleaning. The analysis is descriptive and should not be used as a current needs assessment without newer evidence.

## Reproduction

From the repository root, run `Rscript scripts/01_kaggle_kenya_poverty_analysis.R`. The script uses base R and writes all cleaned data, tables, charts and this report to the project folders.
