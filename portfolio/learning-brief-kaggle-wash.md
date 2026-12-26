# Learning brief: Kenya WASH access in a Kaggle-only portfolio

## Decision question

What does the Kaggle WASH series show about Kenya’s observed service trends, and what should a MEARL or programme team ask before using the results for water-access planning in arid and semi-arid settings?

## What the data shows

The Kaggle file contains annual country and regional observations from 2000 to 2022. Kenya has 23 rows. Safely managed sanitation increased from 24.5% in 2000 to 31.5% in 2022, a gain of 7.0 percentage points.

The Kenya series contains basic-hygiene observations from 2011 to 2022. The value increased from 37.1% to 37.6%, a gain of 0.5 percentage points. Kenya has no observations for the drinking-water indicator in this file. The missingness is a property of this Kaggle extract, not a zero value.

For context within the same file, the 2022 Africa (WHO) aggregate records 25.6% for safely managed sanitation, 33.3% for safely managed drinking water and 25.5% for basic hygiene. The Kenya comparison is incomplete because Kenya’s drinking-water value is missing.

## Learning for MEARL practice

A national time series can help a team frame monitoring questions and test whether a proposed result is moving in the expected direction. It cannot show which Kenyan counties are underserved, whether pastoralist or displaced communities face different access levels, or whether an intervention caused a change.

The project therefore supports a first discussion about trend direction and evidence gaps. It does not support direct targeting of ASAL areas. A programme team would need an authorised subnational source, a clear geographic classification and current field or routine-monitoring evidence before making an allocation decision.

## Questions for programme teams

- Which counties and livelihood zones are included in the intended ASAL caseload?
- Which service definition is being monitored: basic, safely managed, reliable, affordable or functional at the point of use?
- How will seasonal access, water quality, distance and functionality be captured?
- Which groups may be missed by national averages, including pastoralist households, women, children and people with disabilities?
- What feedback or complaints channel will allow communities to report a broken or unsafe service?

## Reproduction

The analysis uses base R only. Run `Rscript scripts/02_kaggle_wash_analysis.R` from the repository root. The raw Kaggle CSV and its column descriptor are stored in `data_raw/wash/`. The cleaned Kenya table, quality checks, report and PNG charts are stored under `data_clean/wash/` and `outputs/wash/`.
