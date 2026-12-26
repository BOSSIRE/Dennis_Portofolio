# Learning brief: using poverty evidence to guide development decisions

## Purpose

This brief translates the project’s county-level poverty analysis into practical learning for development, humanitarian and MEARL teams. It uses only the four CSV files in the Kaggle dataset [Kenya Poverty Metrics by District](https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district).

The analysis is descriptive. It is intended to demonstrate how a reproducible evidence product can support programme questions, prioritisation discussions and follow-up evaluation design.

## Analytical context

The Kaggle dataset contains 2015/16 Kenya Integrated Household Budget Survey metrics presented by county or district label. The project combines:

- Overall poverty headcount rate
- Food-poverty headcount rate
- Hardcore or extreme-poverty headcount rate
- Poverty gap and severity measures
- The proportion of households that sought credit
- The proportion of households that sought and accessed credit

The cleaning pipeline retains 47 county-level records shared across the three poverty files and removes national, residence-type and household-head aggregates.

## Key findings

The mean overall poverty headcount rate across the analysed counties is **40.6%**. The corresponding mean food-poverty rate is **35.4%**, and the mean extreme-poverty rate is **10.6%**.

The highest overall poverty headcount rates in the dataset are reported for:

- Turkana — 79.4%
- Mandera — 77.6%
- Samburu — 75.8%
- Busia — 69.3%
- Garissa — 65.5%

The lowest rates are reported for:

- Nairobi City — 16.7%
- Nyeri — 19.3%
- Meru — 19.4%
- Kirinyaga — 20.0%
- Narok — 22.6%

Overall and food poverty have a Pearson correlation of **0.91** in the county table. The relationship between overall poverty and the share of households that sought credit is **-0.41**. These are descriptive associations. They do not show that one factor causes another.

## What the evidence suggests for programme design

### Use rankings as a starting point, not a complete targeting decision

County rankings can help a programme team identify where to ask further questions. They cannot explain why poverty levels differ, which groups are most affected or which intervention would be suitable. A targeting decision should therefore combine the ranking with current needs information, local consultation, feasibility and protection considerations.

### Keep poverty dimensions separate

Overall poverty, food poverty and extreme poverty describe different aspects of deprivation. A county can have a high overall rate without having the same profile of food insecurity or extreme poverty as another county. Monitoring dashboards should keep these measures visible instead of collapsing them into one score.

### Treat credit access as a question for evaluation

The credit variables show whether households sought credit and whether they accessed it. They do not show whether borrowing improved income, protected food consumption, increased debt stress or supported recovery from shocks. A follow-up evaluation should define these outcomes before treating credit access as evidence of improved resilience.

### Make the evidence-to-action pathway explicit

A useful MEARL product records more than a result. It states the programme decision that the result informs, the person responsible for acting, the timeframe and the indicator that will be reviewed next. This creates a traceable path from data to management action.

## Suggested learning questions

A development or humanitarian team using this evidence could investigate:

1. What factors explain the differences between counties with high and low poverty headcount rates?
2. Do food poverty and extreme poverty affect the same population groups in each county?
3. What barriers prevent households from accessing credit after seeking it?
4. Does access to credit improve food security, income stability or recovery after a shock?
5. Which programme adaptations are supported by community feedback and current local evidence?

## Recommended MEARL actions

1. **Validate the priority list:** compare the Kaggle findings with newer programme assessments before allocating resources.
2. **Add qualitative explanation:** use interviews, focus groups or feedback mechanisms to explain the patterns in the quantitative data.
3. **Disaggregate safely:** where data allows, review differences by sex, age, disability, livelihood group and location without exposing personal information.
4. **Define an action log:** record each evidence-based decision, owner, deadline and follow-up measure.
5. **Plan outcome measurement:** if a programme supports livelihoods or finance access, define the intended change and measure it over time.

## Limitations

The data is cross-sectional and describes 2015/16 estimates. It does not show current conditions, trends or causal effects. The Kaggle dataset does not provide household-level pathways, programme exposure, loan purpose, loan terms or outcome measures. The analysis should therefore be used as a reproducible demonstration and a starting point for further assessment, not as a current needs assessment.

## Reproduce this brief’s analysis

From the repository root, run:

```bash
Rscript scripts/01_kaggle_kenya_poverty_analysis.R
```

The script regenerates the cleaned dataset, quality checks, tables, PNG charts, HTML visual report and the companion analysis report.
