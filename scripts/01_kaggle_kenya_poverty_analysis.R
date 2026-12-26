# Kenya poverty metrics by district: reproducible Kaggle-only analysis
#
# Source dataset:
# https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district
#
# This script uses base R only. It reads the four CSV files in data_raw,
# cleans them, checks their structure, joins county-level measures, creates
# summary outputs and renders the visualisations used in the report.

options(stringsAsFactors = FALSE, scipen = 999)

root <- normalizePath(file.path(getwd()), mustWork = TRUE)
raw_dir <- file.path(root, "data_raw")
clean_dir <- file.path(root, "data_clean")
out_dir <- file.path(root, "outputs")
dir.create(clean_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

stop_if_missing <- function(path) {
  if (!file.exists(path)) stop(paste("Missing required file:", path))
}

as_number <- function(x) {
  x <- gsub(",", "", as.character(x), fixed = TRUE)
  x <- gsub("%", "", x, fixed = TRUE)
  x[x %in% c("", "NA", "N/A", "NULL")] <- NA
  suppressWarnings(as.numeric(x))
}

read_poverty <- function(file, prefix) {
  stop_if_missing(file)
  d <- read.csv(file, check.names = FALSE, na.strings = c("", "NA"))
  names(d) <- c("residence_county", "headcount_rate_pct",
                "distribution_poor_pct", "poverty_gap_pct",
                "severity_poverty_pct", "population_ths", "poor_ths")
  for (nm in names(d)[-1]) d[[nm]] <- as_number(d[[nm]])
  names(d)[-1] <- paste0(prefix, names(d)[-1])
  d
}

read_credit <- function(file) {
  stop_if_missing(file)
  d <- read.csv(file, check.names = FALSE, na.strings = c("", "NA"))
  names(d) <- c("residence_county", "credit_sought_pct",
                "households_ths", "credit_accessed_pct", "credit_seekers_ths")
  for (nm in names(d)[-1]) d[[nm]] <- as_number(d[[nm]])
  d
}

food <- read_poverty(file.path(raw_dir, "food_poverty_est.csv"), "food_")
overall <- read_poverty(file.path(raw_dir, "overall_poverty_est.csv"), "overall_")
hardcore <- read_poverty(file.path(raw_dir, "hardcore_poverty_est.csv"), "hardcore_")
credit <- read_credit(file.path(raw_dir, "credit_access.csv"))

# The Kaggle files contain national, residence-type and sex-of-household-head
# aggregates alongside county observations. The analysis is explicitly county
# level, so only names shared by the three poverty files are retained and known
# non-county aggregates are removed.
aggregate_names <- c("National", "Rural", "Peri-Urban", "Core-Urban",
                     "National Male-Headed", "National Female-Headed",
                     "Rural Male-Headed", "Rural Female-Headed",
                     "Peri-Urban Male-Headed", "Peri-Urban Female-Headed",
                     "Core-Urban Male-Headed", "Core-Urban Female-Headed")

county_names <- Reduce(intersect, list(food$residence_county,
                                       overall$residence_county,
                                       hardcore$residence_county))
county_names <- setdiff(county_names, aggregate_names)

food_c <- food[food$residence_county %in% county_names, ]
overall_c <- overall[overall$residence_county %in% county_names, ]
hardcore_c <- hardcore[hardcore$residence_county %in% county_names, ]
credit_c <- credit[credit$residence_county %in% county_names, ]

clean <- merge(overall_c, food_c, by = "residence_county", all = FALSE)
clean <- merge(clean, hardcore_c, by = "residence_county", all = FALSE)
clean <- merge(clean, credit_c, by = "residence_county", all = FALSE)
clean <- clean[order(-clean$overall_headcount_rate_pct), ]

# Data-quality checks
quality <- data.frame(
  check = c("rows_after_county_filter", "duplicate_county_rows",
            "missing_values", "county_count"),
  value = c(nrow(clean), sum(duplicated(clean$residence_county)),
            sum(is.na(clean)), length(unique(clean$residence_county)))
)
write.csv(quality, file.path(out_dir, "data_quality_checks.csv"), row.names = FALSE)
if (quality$value[quality$check == "duplicate_county_rows"] != 0) stop("Duplicate county rows remain")
if (quality$value[quality$check == "missing_values"] != 0) stop("Missing values remain after join")

write.csv(clean, file.path(clean_dir, "kenya_county_poverty_clean.csv"), row.names = FALSE)

# Descriptive outputs
ranked <- clean[, c("residence_county", "overall_headcount_rate_pct",
                    "food_headcount_rate_pct", "hardcore_headcount_rate_pct",
                    "overall_poverty_gap_pct", "credit_sought_pct",
                    "credit_accessed_pct")]
write.csv(ranked, file.path(out_dir, "county_ranked_metrics.csv"), row.names = FALSE)

correlations <- data.frame(
  relationship = c("Overall poverty vs food poverty",
                   "Overall poverty vs extreme poverty",
                   "Overall poverty vs credit sought"),
  pearson_r = c(cor(clean$overall_headcount_rate_pct, clean$food_headcount_rate_pct),
                cor(clean$overall_headcount_rate_pct, clean$hardcore_headcount_rate_pct),
                cor(clean$overall_headcount_rate_pct, clean$credit_sought_pct))
)
write.csv(correlations, file.path(out_dir, "correlations.csv"), row.names = FALSE)

# Visualisation 1: ranked overall poverty
png(file.path(out_dir, "01_overall_poverty_ranked.png"), width = 1400, height = 900, res = 150)
par(mar = c(8, 5, 3, 2))
plot_data <- clean[order(clean$overall_headcount_rate_pct, decreasing = TRUE), ]
bar_cols <- ifelse(seq_len(nrow(plot_data)) <= 10, "#1B5E73", "#B8CDD3")
barplot(plot_data$overall_headcount_rate_pct,
        names.arg = plot_data$residence_county,
        las = 2, col = bar_cols, border = NA,
        ylab = "Overall poverty headcount rate (%)",
        main = "Overall poverty headcount rate by county",
        ylim = c(0, max(plot_data$overall_headcount_rate_pct) * 1.12))
abline(h = mean(plot_data$overall_headcount_rate_pct), col = "#C45A2A", lty = 2, lwd = 2)
legend("topright", legend = "County mean", col = "#C45A2A", lty = 2, lwd = 2, bty = "n")
dev.off()

# Visualisation 2: overall vs food poverty
png(file.path(out_dir, "02_overall_vs_food_poverty.png"), width = 1200, height = 900, res = 150)
par(mar = c(5, 5, 3, 2))
plot(clean$overall_headcount_rate_pct, clean$food_headcount_rate_pct,
     pch = 19, col = "#1B5E73", cex = 1.1,
     xlab = "Overall poverty headcount rate (%)",
     ylab = "Food poverty headcount rate (%)",
     main = "Overall and food poverty move together across counties")
text(clean$overall_headcount_rate_pct, clean$food_headcount_rate_pct,
     labels = clean$residence_county, pos = 4, cex = 0.55, col = "#333333")
abline(lm(food_headcount_rate_pct ~ overall_headcount_rate_pct, data = clean),
       col = "#C45A2A", lwd = 2)
dev.off()

# Visualisation 3: overall poverty vs credit-seeking rate
png(file.path(out_dir, "03_poverty_vs_credit_seeking.png"), width = 1200, height = 900, res = 150)
par(mar = c(5, 5, 3, 2))
plot(clean$overall_headcount_rate_pct, clean$credit_sought_pct,
     pch = 19, col = "#2B7A4B", cex = 1.1,
     xlab = "Overall poverty headcount rate (%)",
     ylab = "Households that sought credit (%)",
     main = "Poverty and credit-seeking patterns across counties")
text(clean$overall_headcount_rate_pct, clean$credit_sought_pct,
     labels = clean$residence_county, pos = 4, cex = 0.55, col = "#333333")
abline(lm(credit_sought_pct ~ overall_headcount_rate_pct, data = clean),
       col = "#C45A2A", lwd = 2)
dev.off()

# Write a concise findings report from the computed values.
top5 <- head(clean[order(-clean$overall_headcount_rate_pct), ], 5)
bottom5 <- head(clean[order(clean$overall_headcount_rate_pct), ], 5)
mean_overall <- mean(clean$overall_headcount_rate_pct)
mean_food <- mean(clean$food_headcount_rate_pct)
mean_hardcore <- mean(clean$hardcore_headcount_rate_pct)
mean_credit <- mean(clean$credit_sought_pct)

fmt_rows <- function(d) paste(sprintf("- %s: %.1f%%", d$residence_county, d$overall_headcount_rate_pct), collapse = "\n")

report <- c(
"# Kenya county poverty analysis",
"",
"## Scope and source",
"",
"This report uses only the four CSV files from the Kaggle dataset [Kenya Poverty Metrics by District](https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district). The dataset describes 2015/16 Kenya Integrated Household Budget Survey metrics as presented on Kaggle.",
"",
"The analysis keeps county-level observations shared across the poverty files and removes national, residence-type and household-head aggregates. No outside data is joined to the analysis.",
"",
"## Cleaning and quality checks",
"",
paste0("The cleaning pipeline produced ", nrow(clean), " county records. It found ", quality$value[quality$check == "duplicate_county_rows"], " duplicate county rows and ", quality$value[quality$check == "missing_values"], " missing values after the county-level join."),
"",
"The full cleaning logic is in `scripts/01_kaggle_kenya_poverty_analysis.R`. The cleaned file and quality-check output are stored in `data_clean/` and `outputs/`.",
"",
"## Findings",
"",
paste0("The mean overall poverty headcount rate across the analysed counties is **", round(mean_overall, 1), "%**. The corresponding mean food-poverty rate is **", round(mean_food, 1), "%**, and the mean extreme-poverty headcount rate is **", round(mean_hardcore, 1), "%**."),
"",
paste0("The five counties with the highest overall poverty headcount rates are:\n", fmt_rows(top5)),
"",
paste0("The five counties with the lowest overall poverty headcount rates are:\n", fmt_rows(bottom5)),
"",
paste0("Overall and food poverty have a Pearson correlation of **", round(correlations$pearson_r[1], 2), "**, showing that counties with higher overall poverty also tend to have higher food poverty in this dataset."),
"",
paste0("The correlation between overall poverty and the share of households that sought credit is **", round(correlations$pearson_r[3], 2), "**. This is an association, not evidence that credit-seeking causes poverty or reduces it."),
"",
paste0("Across the county records, an average of **", round(mean_credit, 1), "%** of households sought credit. The credit-access measure should be read alongside poverty levels because the dataset does not identify loan purpose, loan terms, outcomes or household-level pathways."),
"",
"## Development and MEARL implications",
"",
"1. **Prioritise by need, then investigate locally.** County rankings can support initial targeting discussions, but programme teams should validate the reasons behind differences through local assessment and community engagement.",
"2. **Track food and extreme poverty separately.** A single overall poverty rate can hide differences in depth and severity. Using several measures produces a more useful monitoring picture.",
"3. **Treat access to finance as a monitoring question.** The credit variables describe seeking and access, not whether borrowing improved resilience. A follow-up evaluation would need outcomes such as income stability, food consumption, debt burden or recovery after shocks.",
"4. **Document the decision pathway.** A reproducible analysis becomes MEARL evidence when the team records which finding led to which decision, who owned the action and how implementation was reviewed.",
"",
"## Limitations",
"",
"The dataset is a cross-sectional set of 2015/16 estimates. It cannot show trends over time or establish causal relationships. County labels and measures are used exactly as supplied in the Kaggle files after documented cleaning. The analysis is descriptive and should not be used as a current needs assessment without newer evidence.",
"",
"## Reproduction",
"",
"From the repository root, run `Rscript scripts/01_kaggle_kenya_poverty_analysis.R`. The script uses base R and writes all cleaned data, tables, charts and this report to the project folders."
)
writeLines(report, file.path(out_dir, "analysis_report.md"))

# Create a simple public HTML page with the report and visualisations.
html_report <- c(
"<!doctype html>", "<html lang='en'><head><meta charset='utf-8'>",
"<meta name='viewport' content='width=device-width, initial-scale=1'>",
"<title>Kenya county poverty analysis</title>",
"<style>body{font-family:Arial,sans-serif;max-width:1000px;margin:40px auto;padding:0 20px;color:#24343b;line-height:1.55}h1,h2{color:#1b5e73}img{max-width:100%;height:auto;border:1px solid #ddd;margin:10px 0 25px}code{background:#eef3f4;padding:2px 4px}li{margin:8px 0}</style></head><body>",
"<h1>Kenya county poverty analysis</h1>",
"<p>This public report uses only the four CSV files from the Kaggle dataset <a href='https://www.kaggle.com/datasets/doyouevendata/kenya-poverty-metrics-by-district'>Kenya Poverty Metrics by District</a>.</p>",
paste0("<h2>Key results</h2><p>The mean overall poverty headcount rate across the analysed counties is <strong>", round(mean_overall, 1), "%</strong>. The mean food-poverty rate is <strong>", round(mean_food, 1), "%</strong>, and the mean extreme-poverty rate is <strong>", round(mean_hardcore, 1), "%</strong>.</p>"),
paste0("<p>Overall poverty and food poverty have a Pearson correlation of <strong>", round(correlations$pearson_r[1], 2), "</strong>. This is a descriptive association, not a causal estimate.</p>"),
"<h2>Visualisations</h2>", "<img src='../outputs/01_overall_poverty_ranked.png' alt='Overall poverty rate by county'>",
"<img src='../outputs/02_overall_vs_food_poverty.png' alt='Overall poverty compared with food poverty'>",
"<img src='../outputs/03_poverty_vs_credit_seeking.png' alt='Overall poverty compared with credit-seeking rate'>",
"<h2>Reproducibility</h2><p>Run <code>Rscript scripts/01_kaggle_kenya_poverty_analysis.R</code> from the repository root. The script uses base R only and regenerates the cleaned dataset, quality checks, tables, visualisations and this report.</p>",
"<p><a href='../outputs/analysis_report.md'>Read the full analysis report</a> · <a href='../data_source.md'>Read the data-source note</a></p>",
"</body></html>"
)
writeLines(html_report, file.path(out_dir, "index.html"))

message("Analysis complete: ", nrow(clean), " county records.")
