# Reproducible WHO/UNICEF immunization data story for Kenya and East Africa
# Source API: https://sdmx.data.unicef.org/ws/public/sdmxapi/rest/data/UNICEF,GLOBAL_DATAFLOW,1.0/
# Uses base R only.

options(stringsAsFactors = FALSE)
root <- getwd()
raw_dir <- file.path(root, "data_raw", "immunization")
out_dir <- file.path(root, "outputs", "immunization")
clean_dir <- file.path(root, "data_clean", "immunization")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(clean_dir, recursive = TRUE, showWarnings = FALSE)

raw_path <- file.path(raw_dir, "east_africa_wuenic.csv")
if (!file.exists(raw_path)) stop("Missing UNICEF SDMX CSV: ", raw_path)

raw <- read.csv(raw_path, check.names = FALSE, na.strings = c("", "NA", "N/A", ".."), strip.white = TRUE)
required <- c("REF_AREA", "INDICATOR", "SEX", "TIME_PERIOD", "OBS_VALUE", "UNIT_MEASURE", "DATA_SOURCE", "SOURCE_LINK")
missing_cols <- setdiff(required, names(raw))
if (length(missing_cols) > 0) stop("Missing expected columns: ", paste(missing_cols, collapse = ", "))

country_names <- c(KEN = "Kenya", UGA = "Uganda", TZA = "Tanzania", RWA = "Rwanda", ETH = "Ethiopia", SOM = "Somalia", SSD = "South Sudan", BDI = "Burundi", DJI = "Djibouti", ERI = "Eritrea")
indicator_names <- c(IM_DTP1 = "DTP1", IM_DTP3 = "DTP3", IM_MCV1 = "MCV1", IM_MCV2 = "MCV2")
clean <- raw[raw$REF_AREA %in% names(country_names) & raw$INDICATOR %in% names(indicator_names), required]
clean$country <- unname(country_names[clean$REF_AREA])
clean$indicator_name <- unname(indicator_names[clean$INDICATOR])
clean$year <- as.integer(clean$TIME_PERIOD)
clean$value_pct <- as.numeric(clean$OBS_VALUE)
clean <- clean[order(clean$country, clean$indicator_name, clean$year), ]
write.csv(clean, file.path(clean_dir, "east_africa_wuenic_clean.csv"), row.names = FALSE, na = "")

checks <- data.frame(
  check = c("raw_rows", "clean_rows", "duplicate_country_indicator_year", "missing_values", "values_below_zero", "values_above_100", "countries", "indicators", "years"),
  value = c(
    nrow(raw), nrow(clean), sum(duplicated(clean[c("REF_AREA", "INDICATOR", "year")])), sum(is.na(clean$value_pct)), sum(clean$value_pct < 0, na.rm = TRUE), sum(clean$value_pct > 100, na.rm = TRUE), length(unique(clean$country)), length(unique(clean$indicator_name)), paste(min(clean$year), max(clean$year), sep = "-")
  ),
  stringsAsFactors = FALSE
)
write.csv(checks, file.path(out_dir, "data_quality_checks.csv"), row.names = FALSE)

kenya <- clean[clean$REF_AREA == "KEN", ]
snapshot <- clean[clean$year == 2025, c("country", "REF_AREA", "indicator_name", "value_pct")]
snapshot <- snapshot[order(snapshot$indicator_name, snapshot$value_pct, decreasing = TRUE), ]
write.csv(snapshot, file.path(out_dir, "2025_country_snapshot.csv"), row.names = FALSE)

kenya_wide <- reshape(kenya[c("year", "indicator_name", "value_pct")], idvar = "year", timevar = "indicator_name", direction = "wide")
names(kenya_wide) <- sub("value_pct\\.", "", names(kenya_wide))
write.csv(kenya_wide[order(kenya_wide$year), ], file.path(out_dir, "kenya_trend_summary.csv"), row.names = FALSE)

# Visual 1: Kenya's routine immunization trend.
png(file.path(out_dir, "01_kenya_immunization_trends.png"), width = 1400, height = 900, res = 150)
mat <- sapply(c("DTP1", "DTP3", "MCV1", "MCV2"), function(ind) kenya$value_pct[kenya$indicator_name == ind][match(2015:2025, kenya$year[kenya$indicator_name == ind])])
matplot(2015:2025, mat, type = "o", pch = c(16, 17, 15, 18), lty = 1, lwd = 2, col = c("#1769AA", "#2E8B57", "#C45A2A", "#7A4EAB"), ylim = c(0, 105), xlab = "Year", ylab = "Estimated coverage (%)", main = "Kenya routine immunization coverage, 2015–2025")
legend("bottomleft", legend = c("DTP1", "DTP3", "MCV1", "MCV2"), col = c("#1769AA", "#2E8B57", "#C45A2A", "#7A4EAB"), pch = c(16, 17, 15, 18), lty = 1, lwd = 2, bty = "n", ncol = 2)
grid(nx = NA, col = "grey90")
dev.off()

# Visual 2: 2025 East Africa comparison of DTP3 and MCV2.
compare <- clean[clean$year == 2025 & clean$indicator_name %in% c("DTP3", "MCV2"), ]
wide <- reshape(compare[c("country", "indicator_name", "value_pct")], idvar = "country", timevar = "indicator_name", direction = "wide")
wide <- wide[order(wide$value_pct.DTP3), ]
png(file.path(out_dir, "02_east_africa_2025_dtp3_mcv2.png"), width = 1500, height = 950, res = 150)
barplot(t(as.matrix(wide[c("value_pct.DTP3", "value_pct.MCV2")])), beside = TRUE, names.arg = wide$country, las = 2, col = c("#2E8B57", "#7A4EAB"), ylim = c(0, 110), ylab = "Estimated coverage (%)", main = "East Africa immunization coverage in 2025")
legend("top", legend = c("DTP3", "MCV2"), fill = c("#2E8B57", "#7A4EAB"), bty = "n", horiz = TRUE)
grid(nx = NA, col = "grey90")
dev.off()

kenya_2024_dtp3 <- kenya$value_pct[kenya$year == 2024 & kenya$indicator_name == "DTP3"]
kenya_2025_dtp3 <- kenya$value_pct[kenya$year == 2025 & kenya$indicator_name == "DTP3"]
kenya_2025_mcv2 <- kenya$value_pct[kenya$year == 2025 & kenya$indicator_name == "MCV2"]
kenya_2025_dtp1 <- kenya$value_pct[kenya$year == 2025 & kenya$indicator_name == "DTP1"]

report <- c(
  "Kenya immunization data story: following children through the routine schedule", "",
  "Story focus", "",
  "Recent WHO and UNICEF estimates show that the immunization story is not only about whether children start vaccination. It is also about whether coverage is maintained through later doses and whether national figures are strong enough to guide local action.", "",
  "What the recent data says", "",
  paste0("In the 2025 WHO/UNICEF revision, Kenya's estimated DTP3 coverage is ", kenya_2025_dtp3, "%, compared with ", kenya_2025_dtp1, "% for DTP1."),
  paste0("Kenya's estimated MCV2 coverage is ", kenya_2025_mcv2, "% in 2025. MCV2 is a later measles-containing vaccine dose, so it is a useful signal of completion but not a direct dropout calculation because the doses are given at different points in the schedule."),
  paste0("Kenya's DTP3 estimate changes from ", kenya_2024_dtp3, "% in 2024 to ", kenya_2025_dtp3, "% in 2025, while MCV2 rises to ", kenya_2025_mcv2, "% in 2025."), "",
  "The regional picture", "",
  "The 2025 estimates vary widely across the selected East African countries. Rwanda and Uganda record high DTP3 coverage, while Somalia and South Sudan remain much lower. MCV2 coverage is lower than DTP3 in several countries, with particularly large gaps in Uganda, Somalia and South Sudan.", "",
  "What this means for programmes", "",
  "The pattern points to questions about continuity, access to later services, outreach, stock availability, recording practices and the experience of families who do not complete the routine schedule. The next step is to connect national estimates with county, facility, stock, outreach and community-feedback data.", "",
  "What the data cannot tell us", "",
  "These are national estimates, not county-level results. They do not identify which communities are missed, why coverage changes, or whether a programme caused the observed pattern. MCV2 and DTP3 are also administered at different times, so their difference should not be presented as a precise dropout rate.", "",
  "Reproduction", "",
  "Run `Rscript scripts/04_open_immunization_data_story.R` from the repository root. The script uses base R and the UNICEF SDMX CSV stored in `data_raw/immunization/`."
)
writeLines(report, file.path(out_dir, "analysis_report.md"))
message("Immunization data story complete: ", out_dir)
