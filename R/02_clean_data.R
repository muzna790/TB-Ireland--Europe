# =============================================================================
# 02_clean_data.R
# Purpose : Restrict to Ireland, the EU/EEA and the UK; tidy country names;
#           derive notified case counts; save an analysis-ready dataset.
# Input   : data/raw/who_tb_data.csv
# Output  : data/processed/tb_europe.csv and .rds
# =============================================================================

library(dplyr)
library(readr)
library(here)

who_tb <- read_csv(here("data", "raw", "who_tb_data.csv"), show_col_types = FALSE)

# --- 1. Define the comparison group -----------------------------------------
# EU/EEA = 27 EU member states + Iceland, Liechtenstein, Norway (the ECDC
# reporting group). Liechtenstein is not in the WHO burden file.
# The UK is kept as an extra comparator because it is Ireland's closest
# neighbour, but it is labelled separately and NOT counted in EU/EEA summaries.
eu_eea <- c(
  "AUT", "BEL", "BGR", "HRV", "CYP", "CZE", "DNK", "EST", "FIN", "FRA",
  "DEU", "GRC", "HUN", "IRL", "ITA", "LVA", "LTU", "LUX", "MLT", "NLD",
  "POL", "PRT", "ROU", "SVK", "SVN", "ESP", "SWE",          # EU-27
  "ISL", "LIE", "NOR"                                      # EEA
)

tb_europe <- who_tb |>
  filter(iso3 %in% c(eu_eea, "GBR")) |>
  mutate(
    # Shorter, plot-friendly names
    country = case_when(
      iso3 == "GBR" ~ "United Kingdom",
      iso3 == "NLD" ~ "Netherlands",
      TRUE ~ country
    ),
    group = case_when(
      iso3 == "IRL" ~ "Ireland",
      iso3 == "GBR" ~ "United Kingdom",
      TRUE          ~ "Other EU/EEA"
    ),
    in_eu_eea = iso3 %in% eu_eea,
    # WHO publishes the notification RATE; derive an approximate COUNT so we
    # can model counts with a population offset. Rates are rounded to 2
    # significant figures, so these counts are approximate.
    c_newinc_num = round(c_newinc_100k * e_pop_num / 1e5)
  ) |>
  select(
    country, iso3, group, in_eu_eea, year,
    pop          = e_pop_num,
    inc_rate     = e_inc_100k,      # WHO-estimated incidence per 100,000
    inc_num      = e_inc_num,       # WHO-estimated incident cases
    notif_rate   = c_newinc_100k,   # notified (new + relapse) per 100,000
    notif_num    = c_newinc_num,    # derived notified count
    mort_rate    = e_mort_100k,     # estimated TB deaths per 100,000
    mort_num     = e_mort_num,      # estimated TB deaths
    cfr,                            # estimated case fatality ratio
    cdr          = c_cdr            # case detection rate / treatment coverage (%)
  ) |>
  arrange(country, year)

# --- 2. Basic checks ---------------------------------------------------------
stopifnot(
  n_distinct(tb_europe$iso3) == 30,            # 29 EU/EEA + UK
  !any(duplicated(tb_europe[c("iso3", "year")]))
)

missing_summary <- tb_europe |>
  summarise(across(everything(), ~ sum(is.na(.x)))) |>
  tidyr::pivot_longer(everything(), names_to = "variable", values_to = "n_missing") |>
  filter(n_missing > 0)
print(missing_summary)

# --- 3. Save -------------------------------------------------------------------
dir.create(here("data", "processed"), recursive = TRUE, showWarnings = FALSE)
write_csv(tb_europe, here("data", "processed", "tb_europe.csv"))
saveRDS(tb_europe, here("data", "processed", "tb_europe.rds"))
message("Saved ", nrow(tb_europe), " rows (", n_distinct(tb_europe$iso3),
        " countries, ", min(tb_europe$year), "-", max(tb_europe$year), ")")
