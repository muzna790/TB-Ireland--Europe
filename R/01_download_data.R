# =============================================================================
# 01_download_data.R
# Purpose : Download WHO tuberculosis (TB) burden estimates and save a raw copy
# Source  : WHO Global TB Programme burden estimates, as curated for
#           TidyTuesday (2025-11-11) via the getTBinR package (Sam Abbott).
#           Licence of the underlying WHO data: CC BY-NC-SA 3.0 IGO.
# Output  : data/raw/who_tb_data.csv
# =============================================================================

library(readr)
library(here)

url <- paste0(
  "https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/",
  "data/2025/2025-11-11/who_tb_data.csv"
)

raw_path <- here("data", "raw", "who_tb_data.csv")

# Only download if we don't already have a local copy, so re-running the
# pipeline does not fetch the data again each time.
if (!file.exists(raw_path)) {
  message("Downloading WHO TB data ...")
  dir.create(dirname(raw_path), recursive = TRUE, showWarnings = FALSE)
  who_tb <- read_csv(url, show_col_types = FALSE)
  write_csv(who_tb, raw_path)
} else {
  message("Raw data already present: ", raw_path)
}

# --- Alternative: pull the very latest WHO release directly -----------------
# The getTBinR package downloads straight from WHO. If WHO's file locations
# have not changed, this gives the newest year available:
#
#   install.packages("getTBinR")
#   who_tb <- getTBinR::get_tb_burden()
#
# The variable names are identical, so the rest of the pipeline still works.
