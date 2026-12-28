Learning brief: a data story about maternal mortality and RMNCH

Decision question

What can a long-run maternal mortality series tell a programme or MEARL team about change and inequality, and what additional evidence is needed before acting on it?

The context

Reproductive, Maternal, Newborn and Child Health (RMNCH) is a broad agenda. This project focuses on one important outcome within it: maternal mortality. The purpose is not to present one indicator as a complete picture of health, but to show how a historical dataset can help a team frame a more useful programme conversation.

The evidence

The Kaggle file contains 195 country or territory records with annual maternal mortality ratio values from 1990 to 2021. Kenya’s value falls from 728 deaths per 100,000 live births in 1990 to 342 in 2021 in this extract. The Sub-Saharan Africa median falls from 769 to 396.5 over the same period.

The 2021 comparison also shows a wide development-group gap. The median is 480 for the low human-development group and 8 for the very-high human-development group. The comparison does not explain why these differences exist, but it shows why national progress and continuing inequality must be considered together.

The meaning for MEARL practice

The central learning is that a positive trend can still leave important questions unanswered. A lower national or regional figure does not tell us which counties, facilities or population groups face the greatest risk. It does not show whether services are accessible, respectful, good quality or trusted by communities.

A useful MEARL response is therefore to treat this analysis as a signal for further learning. Teams can combine it with current subnational data, facility records, community feedback and qualitative work to understand where the largest gaps remain and what programme adaptation may be required.

Questions to take forward

- Which counties and population groups are hidden by the national average?
- Which parts of the continuum of care need the most attention: contraception, antenatal care, skilled birth attendance, emergency obstetric care, postnatal care or referral?
- Are improvements reaching adolescents, people with disabilities, displaced communities and remote households?
- How will programmes monitor respectful care, informed choice and community feedback alongside mortality indicators?
- Which changes can reasonably be expected during the programme period, and which require longer-term system change?

Limits of the story

The dataset is country or territory level and measures maternal mortality only. It does not directly measure reproductive, newborn or child-health outcomes. It does not identify county, facility, wealth, age, disability, refugee or pastoralist differences, and it does not establish causality or programme impact. It should support questions and learning, not replace a current needs assessment.

Reproduction

Run `Rscript scripts/03_kaggle_rmnch_analysis.R` from the repository root. The script uses base R only. It reads the raw Kaggle CSV in `data_raw/rmnch/` and writes cleaned data, quality checks, summary tables, reports and PNG visualisations under `data_clean/rmnch/` and `outputs/rmnch/`.
