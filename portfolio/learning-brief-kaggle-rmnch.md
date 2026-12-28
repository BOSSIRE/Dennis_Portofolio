# Learning brief: maternal mortality patterns in a Kaggle-only Reproductive, Maternal, Newborn and Child Health (RMNCH) portfolio

## Decision question

What does the Kaggle maternal mortality series show about long-run Reproductive, Maternal, Newborn and Child Health (RMNCH) inequality, and what should a programme or MEARL team ask before using it for planning?

## What the data shows

The file contains 195 country or territory records with maternal mortality ratio values from 1990 to 2021. The indicator is maternal deaths per 100,000 live births.

Kenya’s value falls from 728 in 1990 to 342 in 2021 in this extract. The median for countries coded to Sub-Saharan Africa falls from 769 to 396.5 over the same period. Kenya’s 2021 value is below the SSA median, while remaining high in absolute terms compared with the levels shown for higher-development groups.

Across the UNDP developing-region codes, the 2021 median is 396.5 for SSA, 140 for South Asia, 80 for East Asia and the Pacific, 67 for Latin America and the Caribbean, 40 for Arab States and 17 for Europe and Central Asia. The 2021 median is 480 for the low human-development group and 8 for the very-high group.

## Learning for MEARL practice

A long-run indicator can help a team frame questions about equity, trend direction and the scale of Reproductive, Maternal, Newborn and Child Health (RMNCH) challenges. This dataset measures maternal mortality only, so it is one entry point rather than a complete picture of RMNCH. Group medians make broad differences visible, but they do not explain how change happened.

The series is country-level. It does not identify county, facility, wealth, age, disability, refugee or pastoralist differences. It also measures maternal mortality only. It does not directly measure newborn survival, child health, reproductive choice, service quality, respectful care or access barriers.

## Questions for programme teams

- Which groups and locations are experiencing the highest risk within the country average?
- Which parts of the continuum of care are weakest: contraception, antenatal care, skilled birth attendance, emergency obstetric care, postnatal care or referral?
- How will a programme monitor respectful care, informed choice and community feedback alongside mortality indicators?
- Which results are expected within the programme period, and which require longer-term system change?
- How will the team test whether improvements reach adolescents, people with disabilities, displaced communities and remote households?

## Reproduction

Run `Rscript scripts/03_kaggle_rmnch_analysis.R` from the repository root. The script uses base R only. It reads the raw Kaggle CSV in `data_raw/rmnch/` and writes cleaned data, quality checks, summary tables, reports and PNG visualisations under `data_clean/rmnch/` and `outputs/rmnch/`.
