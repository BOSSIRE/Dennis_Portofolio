# Reproducible Kaggle Reproductive, Maternal, Newborn and Child Health (RMNCH) analysis
# Source: https://www.kaggle.com/datasets/iamsouravbanerjee/maternal-mortality-dataset
# Uses base R only.

options(stringsAsFactors = FALSE)
root <- getwd()
raw_dir <- file.path(root, "data_raw", "rmnch")
out_dir <- file.path(root, "outputs", "rmnch")
clean_dir <- file.path(root, "data_clean", "rmnch")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(clean_dir, recursive = TRUE, showWarnings = FALSE)

csv_path <- file.path(raw_dir, "Maternal Mortality.csv")
if (!file.exists(csv_path)) stop("Missing Kaggle CSV: ", csv_path)

raw <- read.csv(csv_path, check.names = FALSE, na.strings = c("", "NA", "N/A", ".."), strip.white = TRUE)
year_cols <- grep("Maternal Mortality Ratio", names(raw), value = TRUE)
expected_meta <- c("ISO3", "Country", "Continent", "Hemisphere", "Human Development Groups", "UNDP Developeing Regions", "HDI Rank (2021)")
missing_meta <- setdiff(expected_meta, names(raw))
if (length(missing_meta) > 0) stop("Missing expected columns: ", paste(missing_meta, collapse = ", "))
if (length(year_cols) != 32) stop("Expected 32 annual MMR columns, found ", length(year_cols))

names(raw)[match(expected_meta, names(raw))] <- c("iso3", "country", "continent", "hemisphere", "human_development_group", "undp_region", "hdi_rank_2021")
raw$iso3 <- trimws(raw$iso3)
raw$country <- trimws(raw$country)
raw$continent <- trimws(raw$continent)
raw$human_development_group <- trimws(raw$human_development_group)
raw$undp_region <- trimws(raw$undp_region)
raw$hdi_rank_2021 <- suppressWarnings(as.numeric(raw$hdi_rank_2021))

# Wide-to-long transformation using only base R.
years <- 1990:2021
long_parts <- lapply(seq_along(year_cols), function(i) {
  data.frame(
    iso3 = raw$iso3,
    country = raw$country,
    continent = raw$continent,
    hemisphere = raw$hemisphere,
    human_development_group = raw$human_development_group,
    undp_region = raw$undp_region,
    hdi_rank_2021 = raw$hdi_rank_2021,
    year = years[i],
    mmr = suppressWarnings(as.numeric(raw[[year_cols[i]]])),
    stringsAsFactors = FALSE
  )
})
long <- do.call(rbind, long_parts)
long <- long[order(long$iso3, long$year), ]

# Keep a cleaned wide metadata table and the long analytical table.
clean <- long[!is.na(long$iso3) & nzchar(long$iso3), ]
write.csv(clean, file.path(clean_dir, "rmnch_maternal_mortality_long_clean.csv"), row.names = FALSE, na = "")

# Quality checks.
check <- data.frame(
  check = c("raw_rows", "raw_columns", "year_columns", "long_rows", "unique_iso3", "duplicate_country_year_rows",
            "min_year", "max_year", "missing_mmr_values", "negative_mmr_values", "missing_country_values", "missing_region_values"),
  value = c(nrow(raw), ncol(raw), length(year_cols), nrow(clean), length(unique(clean$iso3)),
            sum(duplicated(clean[c("iso3", "year")])), min(clean$year), max(clean$year), sum(is.na(clean$mmr)),
            sum(clean$mmr < 0, na.rm = TRUE), sum(is.na(clean$country) | clean$country == ""), sum(is.na(clean$undp_region) | clean$undp_region == "")),
  stringsAsFactors = FALSE
)
write.csv(check, file.path(out_dir, "data_quality_checks.csv"), row.names = FALSE, na = "")

# Period summaries by UNDP developing region and human-development group.
periods <- c(1990, 2000, 2010, 2021)
period <- clean[clean$year %in% periods, ]
region_summary <- do.call(rbind, lapply(periods, function(y) {
  d <- period[period$year == y, ]
  regions <- sort(unique(d$undp_region[!is.na(d$undp_region) & nzchar(d$undp_region)]))
  do.call(rbind, lapply(regions, function(r) {
    x <- d$mmr[d$undp_region == r & !is.na(d$mmr)]
    data.frame(year = y, undp_region = r, countries_with_value = sum(!is.na(x)), median_mmr = if (length(x)) median(x, na.rm = TRUE) else NA,
               mean_mmr = if (length(x)) mean(x, na.rm = TRUE) else NA, stringsAsFactors = FALSE)
  }))
}))
write.csv(region_summary, file.path(out_dir, "region_period_summary.csv"), row.names = FALSE, na = "")

hdi_summary <- do.call(rbind, lapply(periods, function(y) {
  d <- period[period$year == y, ]
  groups <- sort(unique(d$human_development_group[!is.na(d$human_development_group) & nzchar(d$human_development_group)]))
  do.call(rbind, lapply(groups, function(g) {
    x <- d$mmr[d$human_development_group == g & !is.na(d$mmr)]
    data.frame(year = y, human_development_group = g, countries_with_value = sum(!is.na(x)), median_mmr = if (length(x)) median(x, na.rm = TRUE) else NA,
               mean_mmr = if (length(x)) mean(x, na.rm = TRUE) else NA, stringsAsFactors = FALSE)
  }))
}))
write.csv(hdi_summary, file.path(out_dir, "human_development_period_summary.csv"), row.names = FALSE, na = "")

# Kenya and SSA trajectories.
kenya <- clean[clean$iso3 == "KEN", c("country", "iso3", "year", "mmr")]
ssa <- clean[clean$undp_region == "SSA", ]
ssa_summary <- aggregate(mmr ~ year, data = ssa, FUN = function(x) median(x, na.rm = TRUE))
names(ssa_summary)[2] <- "ssa_median_mmr"
kenya_ssa <- merge(kenya, ssa_summary, by = "year", all.x = TRUE)
kenya_ssa <- kenya_ssa[order(kenya_ssa$year), ]
write.csv(kenya_ssa, file.path(out_dir, "kenya_and_ssa_trends.csv"), row.names = FALSE, na = "")

# Cross-sectional rankings for the latest year.
latest <- clean[clean$year == 2021 & !is.na(clean$mmr), c("country", "iso3", "continent", "undp_region", "human_development_group", "mmr")]
latest <- latest[order(-latest$mmr), ]
write.csv(latest, file.path(out_dir, "latest_year_country_rankings.csv"), row.names = FALSE, na = "")

# Change summary using the same country records at the first and last observed years.
first_last <- merge(clean[clean$year == 1990, c("iso3", "country", "mmr")], clean[clean$year == 2021, c("iso3", "mmr")], by = "iso3", suffixes = c("_1990", "_2021"))
first_last$change <- first_last$mmr_2021 - first_last$mmr_1990
first_last$pct_change <- 100 * first_last$change / first_last$mmr_1990
write.csv(first_last[order(first_last$change), ], file.path(out_dir, "country_change_1990_2021.csv"), row.names = FALSE, na = "")

# Plot 1: Kenya against SSA median.
png(file.path(out_dir, "01_kenya_vs_ssa_mmr_trend.png"), width = 1200, height = 750, res = 120)
par(mar = c(5, 5, 3, 2))
ylim <- range(c(kenya_ssa$mmr, kenya_ssa$ssa_median_mmr), na.rm = TRUE)
plot(kenya_ssa$year, kenya_ssa$mmr, type = "o", pch = 16, col = "#1769AA", ylim = c(0, max(ylim) * 1.08),
     xlab = "Year", ylab = "Maternal deaths per 100,000 live births", main = "Kenya maternal mortality ratio and SSA median")
lines(kenya_ssa$year, kenya_ssa$ssa_median_mmr, type = "o", pch = 17, col = "#C45A2A")
legend("topright", legend = c("Kenya", "SSA median"), col = c("#1769AA", "#C45A2A"), pch = c(16, 17), lty = 1, bty = "n")
grid(col = "grey90")
dev.off()

# Plot 2: regional medians in 1990 and 2021.
rs <- region_summary[region_summary$year %in% c(1990, 2021), ]
regions <- sort(unique(rs$undp_region))
mat <- sapply(c(1990, 2021), function(y) rs$median_mmr[match(regions, rs$undp_region) & rs$year == y])
# Safer construction with explicit matching.
mat <- matrix(NA, nrow = length(regions), ncol = 2, dimnames = list(regions, c("1990", "2021")))
for (j in seq_along(c(1990, 2021))) {
  y <- c(1990, 2021)[j]
  mat[, j] <- rs$median_mmr[match(regions, rs$undp_region) + 0L]
  mat[, j] <- sapply(regions, function(r) rs$median_mmr[rs$undp_region == r & rs$year == y][1])
}
png(file.path(out_dir, "02_region_median_mmr_1990_2021.png"), width = 1200, height = 760, res = 120)
par(mar = c(9, 5, 3, 2))
barplot(t(mat), beside = TRUE, names.arg = regions, las = 2, col = c("#7FB3D5", "#1769AA"),
        ylab = "Median maternal deaths per 100,000 live births", main = "Regional median MMR: 1990 versus 2021")
legend("topright", legend = c("1990", "2021"), fill = c("#7FB3D5", "#1769AA"), bty = "n")
grid(nx = NA, col = "grey90")
dev.off()

# Plot 3: latest-year distribution by development group.
hd <- hdi_summary[hdi_summary$year == 2021, ]
hd <- hd[order(hd$median_mmr), ]
png(file.path(out_dir, "03_hdi_group_median_mmr_2021.png"), width = 1100, height = 700, res = 120)
par(mar = c(8, 5, 3, 2))
barplot(hd$median_mmr, names.arg = hd$human_development_group, las = 2, col = "#2E8B57",
        ylab = "Median maternal deaths per 100,000 live births", main = "2021 median MMR by human-development group")
text(seq_along(hd$median_mmr), hd$median_mmr, labels = round(hd$median_mmr, 0), pos = 3, cex = .85)
grid(nx = NA, col = "grey90")
dev.off()

kenya_1990 <- kenya$mmr[kenya$year == 1990][1]
kenya_2021 <- kenya$mmr[kenya$year == 2021][1]
report <- c(
  "Reproductive, Maternal, Newborn and Child Health (RMNCH): maternal mortality", "",
  paste0("Story focus: RMNCH means reproductive, maternal, newborn and child health. This project uses maternal mortality as one part of that wider agenda. The story asks what a long-run series can reveal about change, inequality and the questions that development and humanitarian teams should ask next. The Kaggle file contains ", nrow(raw), " country or territory records, ", ncol(raw), " columns and annual maternal mortality ratio values from 1990 to 2021."), "",
  "Why this matters", "",
  "A national average can hide important differences between places and groups. Looking at the direction of change and comparing Kenya with broader regional and development-group patterns can help teams identify where more detailed evidence is needed. It cannot, on its own, explain the causes of maternal deaths or show whether a specific programme worked.", "",
  "What the evidence says", "",
  paste0("Kenya's maternal mortality ratio falls from ", kenya_1990, " deaths per 100,000 live births in 1990 to ", kenya_2021, " in 2021 in this extract."),
  "The wider comparison shows a persistent gap between development groups. These figures do not explain the gap, but they make the scale of inequality visible and create a basis for better questions about access, quality, referral systems, respectful care and wider social conditions.", "",
  "What the story means for programmes", "",
  "The evidence suggests progress over time, but progress should not be treated as the end of the story. A programme team can use this analysis to ask which counties and population groups remain most at risk, where the continuum of care is weakest, and whether improvements are reaching adolescents, people with disabilities, displaced communities and remote households.", "",
  "What this data cannot tell us", "",
  "The source is country-level and measures maternal mortality only. It does not directly measure reproductive, newborn or child-health outcomes, identify subnational differences, establish causality or replace a current needs assessment.", "",
  "Reproduction", "",
  "Run `Rscript scripts/03_kaggle_rmnch_analysis.R` from the repository root. The script uses base R and the Kaggle CSV stored in `data_raw/rmnch/`."
)
writeLines(report, file.path(out_dir, "analysis_report.md"))
message("RMNCH analysis complete: ", out_dir)
