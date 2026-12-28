Learning brief: following children through Kenya’s routine immunization schedule

Decision question

What can recent WHO and UNICEF coverage estimates tell a health or MEARL team about continuity through the routine immunization schedule, and what evidence is needed before acting on the pattern?

The context

DTP1 and DTP3 describe early and later doses of the diphtheria, tetanus and pertussis vaccine. MCV2 is a later dose of a measles-containing vaccine. These indicators help describe routine immunization performance, but they are delivered at different points in the schedule and should not be treated as a precise dropout calculation when simply subtracted from each other.

The evidence

The 2025 WHO/UNICEF revision estimates Kenya’s DTP1 coverage at 91%, DTP3 at 88% and MCV2 at 81%. Kenya’s DTP3 estimate falls from 91% in 2024 to 88% in 2025, while MCV2 rises from 76% to 81% over the same period.

The selected East African comparison shows a wide range in 2025 DTP3 coverage. Rwanda is at 95%, Uganda at 97%, Tanzania at 83%, Ethiopia at 81%, Kenya at 88%, Somalia at 72% and South Sudan at 73%. MCV2 is lower than DTP3 in several countries, including Uganda, Somalia and South Sudan.

The meaning for MEARL practice

The pattern suggests that programme learning should follow the child’s journey through the schedule. A strong early-dose figure does not answer whether families can return for later services. Later-dose gaps may be connected to distance, service timing, stock availability, outreach coverage, migration, trust, recording practices or the way target populations are estimated.

The next step is to connect national estimates with county and facility evidence. Teams can review facility registers, vaccine stock records, outreach microplans, missed-child lists, community feedback and household survey findings. These sources can help explain where the gaps are and what action is realistic.

Questions for programme teams

- Where are children missing later doses, and which groups are most affected?
- Are outreach services reaching remote, mobile, displaced and informal-settlement communities?
- Do facility registers and stock records support the national coverage pattern?
- Are there differences between reported administrative coverage and independent survey evidence?
- What changes in service timing, follow-up or community engagement could improve completion?

Limits of the story

The data covers national estimates for ten selected East African countries from 2015 to 2025. It does not identify county, facility or population-group differences. It does not establish why coverage changed or whether a particular programme caused the pattern. DTP3 and MCV2 are given at different points in the schedule, so their difference is a prompt for investigation rather than a precise dropout rate.

Reproduction

Run `Rscript scripts/04_open_immunization_data_story.R` from the repository root. The script uses base R only. It reads the UNICEF SDMX CSV in `data_raw/immunization/` and writes cleaned data, quality checks, summary tables, reports and PNG visualisations under `data_clean/immunization/` and `outputs/immunization/`.
