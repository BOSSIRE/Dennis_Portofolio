# Reproducible Kaggle WASH analysis
# Source: https://www.kaggle.com/datasets/shreyasur965/clean-water-and-sanitation
# Uses base R only.

options(stringsAsFactors = FALSE)

root <- getwd()
raw_dir <- file.path(root, "data_raw", "wash")
out_dir <- file.path(root, "outputs", "wash")
clean_dir <- file.path(root, "data_clean", "wash")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(clean_dir, recursive = TRUE, showWarnings = FALSE)

csv_path <- file.path(raw_dir, "clean_water_and_sanitation.csv")
if (!file.exists(csv_path)) stop("Missing Kaggle CSV: ", csv_path)

wash <- read.csv(csv_path, check.names = FALSE, na.strings = c("", "NA", "N/A"), strip.white = TRUE)
expected <- c("Entity", "Code", "Year",
              "Share of the population using safely managed sanitation services",
              "Share of the population using safely managed drinking water services",
              "Share of the population with access to a handwashing facility with soap and water at home (basic hygiene service) - Residence: Total")
missing_columns <- setdiff(expected, names(wash))
if (length(missing_columns) > 0) stop("Missing expected columns: ", paste(missing_columns, collapse = ", "))

names(wash) <- c("entity", "code", "year", "sanitation_pct", "water_pct", "hygiene_pct")
wash$entity <- trimws(wash$entity)
wash$code <- trimws(wash$code)
wash$year <- suppressWarnings(as.integer(wash$year))
for (v in c("sanitation_pct", "water_pct", "hygiene_pct")) wash[[v]] <- suppressWarnings(as.numeric(wash[[v]]))

# The analysis uses Kenya country rows only. Regional aggregates remain in the raw data
# and are used only for transparent context in the latest-year comparison.
kenya <- wash[wash$entity == "Kenya" & wash$code == "KEN", c("entity", "code", "year", "sanitation_pct", "water_pct", "hygiene_pct")]
kenya <- kenya[order(kenya$year), ]

if (nrow(kenya) == 0) stop("No Kenya rows found in the Kaggle data.")

# Quality checks
check <- data.frame(
  check = c("raw_rows", "raw_columns", "kenya_rows", "kenya_duplicate_year_rows", "kenya_min_year", "kenya_max_year",
            "kenya_missing_sanitation", "kenya_missing_water", "kenya_missing_hygiene", "kenya_out_of_range_values"),
  value = c(nrow(wash), ncol(wash), nrow(kenya), sum(duplicated(kenya[c("code", "year")])), min(kenya$year), max(kenya$year),
            sum(is.na(kenya$sanitation_pct)), sum(is.na(kenya$water_pct)), sum(is.na(kenya$hygiene_pct)),
            sum(unlist(lapply(kenya[c("sanitation_pct", "water_pct", "hygiene_pct")], function(x) sum(x < 0 | x > 100, na.rm = TRUE))))),
  stringsAsFactors = FALSE
)
write.csv(check, file.path(out_dir, "data_quality_checks.csv"), row.names = FALSE, na = "")
write.csv(kenya, file.path(clean_dir, "kenya_wash_clean.csv"), row.names = FALSE, na = "")

# Long-format file for simple reporting and plotting.
long <- rbind(
  data.frame(entity = kenya$entity, code = kenya$code, year = kenya$year, indicator = "Safely managed sanitation", pct = kenya$sanitation_pct),
  data.frame(entity = kenya$entity, code = kenya$code, year = kenya$year, indicator = "Safely managed drinking water", pct = kenya$water_pct),
  data.frame(entity = kenya$entity, code = kenya$code, year = kenya$year, indicator = "Basic hygiene facility", pct = kenya$hygiene_pct)
)
write.csv(long, file.path(out_dir, "kenya_wash_long.csv"), row.names = FALSE, na = "")

# Find a same-dataset regional comparator where available.
africa <- wash[wash$entity == "Africa (WHO)", ]
latest_year <- max(kenya$year, na.rm = TRUE)
latest_kenya <- kenya[kenya$year == latest_year, ]
latest_africa <- africa[africa$year == latest_year, ]
comparison <- data.frame(
  geography = c("Kenya", "Africa (WHO)"),
  year = latest_year,
  sanitation_pct = c(latest_kenya$sanitation_pct, if (nrow(latest_africa)) latest_africa$sanitation_pct else NA),
  water_pct = c(latest_kenya$water_pct, if (nrow(latest_africa)) latest_africa$water_pct else NA),
  hygiene_pct = c(latest_kenya$hygiene_pct, if (nrow(latest_africa)) latest_africa$hygiene_pct else NA)
)
write.csv(comparison, file.path(out_dir, "latest_kenya_africa_comparison.csv"), row.names = FALSE, na = "")

change <- data.frame(
  indicator = c("Safely managed sanitation", "Safely managed drinking water", "Basic hygiene facility"),
  first_year = c(min(kenya$year[!is.na(kenya$sanitation_pct)]), NA, min(kenya$year[!is.na(kenya$hygiene_pct)])),
  last_year = c(max(kenya$year[!is.na(kenya$sanitation_pct)]), NA, max(kenya$year[!is.na(kenya$hygiene_pct)])),
  first_pct = c(kenya$sanitation_pct[which(!is.na(kenya$sanitation_pct))[1]], NA, kenya$hygiene_pct[which(!is.na(kenya$hygiene_pct))[1]]),
  last_pct = c(tail(kenya$sanitation_pct[!is.na(kenya$sanitation_pct)], 1), NA, tail(kenya$hygiene_pct[!is.na(kenya$hygiene_pct)], 1)),
  stringsAsFactors = FALSE
)
change$change_percentage_points <- change$last_pct - change$first_pct
write.csv(change, file.path(out_dir, "kenya_wash_change_summary.csv"), row.names = FALSE, na = "")

# Plot 1: Kenya trend.
png(file.path(out_dir, "01_kenya_wash_trends.png"), width = 1200, height = 750, res = 120)
par(mar = c(5, 5, 3, 2))
plot(kenya$year, kenya$sanitation_pct, type = "o", pch = 17, col = "#2E8B57", ylim = c(0, 100),
     xlab = "Year", ylab = "Share of population (%)", main = "Kenya WASH service indicators")
if (!all(is.na(kenya$water_pct))) lines(kenya$year, kenya$water_pct, type = "o", pch = 16, col = "#1769AA")
if (!all(is.na(kenya$hygiene_pct))) lines(kenya$year, kenya$hygiene_pct, type = "o", pch = 15, col = "#C45A00")
legend_labels <- c("Safely managed sanitation", if (!all(is.na(kenya$hygiene_pct))) "Basic hygiene facility" else NULL,
                   if (!all(is.na(kenya$water_pct))) "Safely managed drinking water" else "Drinking water: no Kenya observations")
legend_cols <- c("#2E8B57", if (!all(is.na(kenya$hygiene_pct))) "#C45A00" else NULL, "#555555")
legend_pch <- c(17, if (!all(is.na(kenya$hygiene_pct))) 15 else NULL, 4)
legend("topleft", legend = legend_labels, col = legend_cols, pch = legend_pch, lty = 1, bty = "n", lwd = 2)
grid(col = "grey90")
dev.off()

# Plot 2: latest-year Kenya versus Africa (WHO) context.
png(file.path(out_dir, "02_latest_kenya_africa_comparison.png"), width = 1100, height = 700, res = 120)
par(mar = c(8, 5, 3, 2))
vals <- rbind(comparison$sanitation_pct, comparison$water_pct, comparison$hygiene_pct)
vals <- t(vals)
barplot(vals, beside = TRUE, names.arg = c("Sanitation", "Drinking water", "Hygiene"),
        col = c("#1769AA", "#7FB3D5"), ylim = c(0, 100), ylab = "Share of population (%)",
        main = paste("Latest same-dataset comparison (", latest_year, ")", sep = ""), las = 1)
legend("topright", legend = comparison$geography, fill = c("#1769AA", "#7FB3D5"), bty = "n")
grid(nx = NA, col = "grey90")
dev.off()

# Plot 3: observed values and missingness by indicator.
missing_pct <- colMeans(is.na(kenya[c("sanitation_pct", "water_pct", "hygiene_pct")])) * 100
png(file.path(out_dir, "03_kenya_wash_data_completeness.png"), width = 1100, height = 700, res = 120)
par(mar = c(8, 5, 3, 2))
barplot(missing_pct, names.arg = c("Sanitation", "Drinking water", "Hygiene"), las = 2,
        ylim = c(0, max(10, max(missing_pct) + 5)), col = "#8C6BB1", ylab = "Missing rows (%)",
        main = "Kenya WASH data completeness")
text(seq_along(missing_pct), missing_pct, labels = sprintf("%.1f%%", missing_pct), pos = 3, cex = 0.9)
grid(nx = NA, col = "grey90")
dev.off()

# Plain-text report generated from the same calculations.
report <- c(
  "# Kenya WASH access: reproducible analysis report", "",
  paste0("The Kaggle file contains ", nrow(wash), " rows and ", ncol(wash), " columns. The Kenya subset contains ", nrow(kenya), " annual rows from ", min(kenya$year), " to ", max(kenya$year), "."), "",
  "## Findings", "",
  "- Safely managed drinking-water access has no Kenya observations in this Kaggle extract, so no Kenya change is calculated.",
  sprintf("- Safely managed sanitation changed by %.1f percentage points over the same observed period.", change$change_percentage_points[change$indicator == "Safely managed sanitation"]),
  sprintf("- Basic hygiene facility coverage changed by %.1f percentage points over the observed period.", change$change_percentage_points[change$indicator == "Basic hygiene facility"]),
  "- The final chart reports missingness directly because early years do not contain every indicator.", "",
  "## Use for development and humanitarian planning", "",
  "The series can support a first-pass discussion of service gaps, monitoring questions and trend direction. It cannot identify ASAL counties because the Kaggle file is national and regional rather than subnational. Programme teams should pair this portfolio exercise with an authorised, current county-level needs assessment before targeting resources.", "",
  "## Reproduction", "",
  "Run `Rscript scripts/02_kaggle_wash_analysis.R` from the repository root. The script uses only base R and the Kaggle CSV stored in `data_raw/wash/`."
)
writeLines(report, file.path(out_dir, "analysis_report.md"))
message("WASH analysis complete: ", out_dir)
