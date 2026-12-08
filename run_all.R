# =============================================================================
# run_all.R  -  rebuild the whole project from scratch
# Open tb-ireland-europe.Rproj in RStudio, then run:  source("run_all.R")
# =============================================================================

# 1. Install any missing packages ----------------------------------------------
pkgs <- c("tidyverse", "here", "scales", "ggrepel", "patchwork", "gt",
          "sf", "rnaturalearth", "rnaturalearthdata", "svglite",
          "rmarkdown", "knitr")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing) > 0) install.packages(missing)

# 2. Data ------------------------------------------------------------------------
source(here::here("R", "01_download_data.R"))
source(here::here("R", "02_clean_data.R"))

# 3. Report (also writes figures to output/figures and tables to output/tables)
rmd <- here::here("analysis", "tb_ireland_europe_report.Rmd")

# 3a. REPORT.md - displays directly on the GitHub repository page
rmarkdown::render(
  rmd,
  output_format = rmarkdown::github_document(toc = TRUE, html_preview = FALSE),
  output_file   = "REPORT.md",
  output_dir    = here::here()
)

# 3b. Full interactive HTML report (code folding, styled tables).
#     Saved in docs/ so it can be published with GitHub Pages if you upload it.
rmarkdown::render(
  rmd,
  output_format = "html_document",
  output_file   = "index.html",
  output_dir    = here::here("docs")
)
