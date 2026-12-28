Data-quality note: WHO/UNICEF immunization estimates

Provenance

Source: UNICEF Data Warehouse SDMX API, Global Dataflow, 2025 WHO/UNICEF Estimates of National Immunization Coverage revision.

API endpoint used: https://sdmx.data.unicef.org/ws/public/sdmxapi/rest/data/UNICEF,GLOBAL_DATAFLOW,1.0/

Query scope: Kenya, Uganda, Tanzania, Rwanda, Ethiopia, Somalia, South Sudan, Burundi, Djibouti and Eritrea; indicators IM_DTP1, IM_DTP3, IM_MCV1 and IM_MCV2; years 2015–2025; CSV format.

Source documentation: https://data.unicef.org/sdmx-api-documentation/

The raw response is preserved as `data_raw/immunization/east_africa_wuenic.csv`. The API identifies the data source as the WHO/UNICEF estimates of national immunization coverage, 2025 revision.

Structure checks

The raw extract contains 413 rows across 10 countries, four indicators and 11 years. The cleaned file retains the country code, indicator code, year, estimate, unit and source metadata, and adds readable country and indicator names.

Quality checks

The pipeline found zero duplicate country-indicator-year rows, zero missing coverage values, zero values below zero and zero values above 100. The expected time span is 2015–2025.

Interpretation limits

These are national estimates. They do not provide county, facility, wealth, age, disability, refugee or pastoralist differences. They do not establish why coverage changed or whether a programme caused the observed pattern.

DTP1, DTP3 and MCV2 are administered at different points in the immunization schedule. Their differences can help frame questions about continuity, but they should not be reported as a precise dropout rate without a cohort-based analysis.

The WHO/UNICEF methodology reviews country reports, surveys and other available evidence to estimate the most likely coverage level. An estimate may therefore differ from a country’s reported administrative figure. The project presents the API estimate and documents its source rather than treating it as a complete account of service performance.

Reproduction

Run `Rscript scripts/04_open_immunization_data_story.R` from the repository root. The script uses base R and writes the cleaned data, quality checks, summary tables, report and PNG visualisations.
