# Tuberculosis in Ireland and the EU/EEA, 2000–2023

A reproducible R analysis of WHO tuberculosis (TB) burden estimates. It compares Ireland with the other 28 EU/EEA countries (plus the UK), estimates the annual percent change in incidence, checks progress against the WHO **End TB Strategy** milestones, and measures the COVID-19 dip in TB notifications.

**📄 Full report: [REPORT.md](REPORT.md)** (figures, tables and discussion, readable on GitHub)

![Ireland vs EU/EEA](output/figures/fig2_ireland_vs_europe.svg)

## Key findings

| | Ireland | EU/EEA (pooled) |
|---|---|---|
| Estimated incidence, 2023 (per 100,000) | **4.6** | 8.4 |
| Annual percent change, 2000–2023 (95% CI) | −4.2% (−4.8, −3.5) | −4.8% (−5.1, −4.5) |
| Change in incidence rate, 2015–2023 | **−36%** | 22 of 29 countries passed the −20% (2020) milestone |
| Notifications in 2020 vs pre-pandemic trend | −11% (wide CI) | **−24%** |

- Ireland's TB incidence has **roughly halved since 2010**. In 2023 it ranked **10th lowest of 29** EU/EEA countries.
- Ireland **passed the End TB 2020 milestone** (−20% vs 2015) but had not yet reached the 2025 milestone (−50%).
- There is a strong **east–west gradient**: Romania (55/100,000) and Lithuania (28/100,000) are far above Western Europe.
- EU/EEA notifications fell **24% below the expected level in 2020**, then returned to trend by 2023.

## Methods in brief

- **Data:** WHO Global TB Programme burden estimates, 2000–2023 (via the [TidyTuesday 2025-11-11](https://github.com/rfordatascience/tidytuesday/tree/main/data/2025/2025-11-11) extract of [getTBinR](https://github.com/seabbs/getTBinR)).
- **Trend:** a quasi-Poisson log-linear model of cases with a log(population) offset, fitted for each country. APC = (e^β − 1) × 100.
- **COVID-19 effect:** the 2015–2019 trend was projected forward and compared with observed notifications (observed/expected ratio).
- **Tools:** R, tidyverse, ggplot2, sf / rnaturalearth (maps), gt (tables), R Markdown.

## Repository structure

```
tb-ireland-europe/
├── R/
│   ├── 01_download_data.R     # downloads raw WHO data
│   ├── 02_clean_data.R        # filters to EU/EEA + UK, tidies, derives counts
│   └── functions.R            # APC model, expected-vs-observed, plot theme
├── analysis/
│   └── tb_ireland_europe_report.Rmd   # the full analysis and write-up
├── data/                      # filled by the scripts (not stored in the repo)
├── output/
│   ├── figures/               # 6 figures (SVG here; PNG also made locally)
│   └── tables/                # APC, End TB progress, COVID, Table 1 (CSV)
├── REPORT.md                  # the report, rendered for GitHub
├── run_all.R                  # rebuilds everything
└── tb-ireland-europe.Rproj
```

## How to reproduce

1. Clone the repo and open `tb-ireland-europe.Rproj` in RStudio.
2. Run `source("run_all.R")`. This installs any missing packages, downloads the WHO data, rebuilds `REPORT.md` and a full HTML report (`docs/index.html`, with code folding), and saves all figures and tables.

## Limitations

WHO incidence figures are **modelled estimates**. For high-income countries they are largely derived from notifications with an assumed case detection rate, and they are rounded to 2 significant figures. Ireland's mortality estimate is constant from 2015 onwards, so trends in deaths are not interpreted. National data cannot show trends within risk groups (e.g. by country of birth or age). See the report for the full discussion.

## Data licence and acknowledgements

The underlying data are from the World Health Organization, *Global Tuberculosis Report* (licence CC BY-NC-SA 3.0 IGO). They were accessed via Sam Abbott's [getTBinR](https://github.com/seabbs/getTBinR) package and the [TidyTuesday](https://github.com/rfordatascience/tidytuesday) project. Code in this repository is MIT-licensed.

## Author

**Muzna Zaman**, MPH (Epidemiology & Biostatistics), University College Cork

*Initial code scaffolding was developed with AI assistance (Claude, Anthropic). The analysis was reviewed, extended and validated by the author.*
