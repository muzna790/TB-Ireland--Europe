Tuberculosis in Ireland and the EU/EEA, 2000–2023
================
Muzna Zaman, MPH
07 December 2026

- [Background](#background)
- [Data and methods](#data-and-methods)
- [Results](#results)
  - [TB in Ireland over time](#tb-in-ireland-over-time)
  - [Ireland compared with the EU/EEA](#ireland-compared-with-the-eueea)
  - [Annual percent change (APC) by
    country](#annual-percent-change-apc-by-country)
  - [Progress towards the End TB Strategy
    milestones](#progress-towards-the-end-tb-strategy-milestones)
  - [The COVID-19 dip in TB
    notifications](#the-covid-19-dip-in-tb-notifications)
  - [Summary table](#summary-table)
- [Discussion](#discussion)
- [Reproducibility](#reproducibility)

# Background

Ireland is a **low-incidence country** for tuberculosis (TB), defined by
WHO as fewer than 10 cases per 100,000 population per year. In the
EU/EEA, TB burden is still very uneven. Some countries are close to
“pre-elimination”, while a few in eastern Europe still have rates
several times higher.

The **WHO End TB Strategy** (2015 baseline) sets these milestones:

| Milestone | Reduction in TB incidence **rate** | Reduction in TB **deaths** (number) |
|----|----|----|
| 2020 | 20% | 35% |
| 2025 | 50% | 75% |
| 2030 (SDG) | 80% | 90% |

**Aims.** This report describes:

1.  how TB incidence in Ireland changed between 2000 and 2023;
2.  how Ireland compares with the other 28 EU/EEA countries (and the
    UK);
3.  the average annual percent change (APC) in incidence for each
    country;
4.  progress towards the End TB milestones;
5.  the effect of the COVID-19 pandemic on TB notifications.

# Data and methods

**Data.** Country-year estimates from the WHO Global TB Programme
(2000–2023), accessed through the TidyTuesday mirror of the getTBinR
extract (`R/01_download_data.R`). The analysis covers **29 EU/EEA
countries** and the **United Kingdom**. The UK is shown as an extra
comparator and is never counted in EU/EEA summaries.

**Key variables.**

- *Estimated incidence* (`e_inc_100k`, `e_inc_num`): WHO’s modelled
  estimate of all new TB episodes, diagnosed or not.
- *Notification rate* (`c_newinc_100k`): new and relapse cases actually
  reported to the surveillance system.
- *Estimated deaths* (`e_mort_num`) and *case detection rate* (`c_cdr`,
  notified ÷ estimated incidence).

**Statistical methods.**

- *Pooled EU/EEA rate* = Σ estimated cases ÷ Σ population × 100,000 (a
  population-weighted rate). The *EU/EEA median* gives each country
  equal weight.
- *Annual percent change (APC).* For each country, a quasi-Poisson
  log-linear model:
  $\log E[\text{cases}_t] = \beta_0 + \beta_1 \text{year}_t + \log(\text{population}_t)$.
  APC $= (e^{\beta_1}-1)\times100$, with 95% Wald confidence intervals.
  The quasi-Poisson family allows for over-dispersion. Models were
  fitted separately for 2000–2023 and for the End TB period 2015–2023.
- *Progress towards milestones*: % change in the estimated incidence
  rate and in estimated deaths between 2015 and 2023.
- *COVID-19 effect*: the 2015–2019 notification trend was fitted,
  projected forward to 2020–2023, and compared with observed
  notifications (observed/expected ratio).

All analysis was done in R 4.5.3 (tidyverse, ggplot2, sf, gt).

# Results

## TB in Ireland over time

<img src="output/figures/fig1_ireland_trend.svg" alt="" style="display: block; margin: auto;" />

Ireland’s estimated TB incidence fell from **12 per 100,000** in 2000
(440 cases) to **4.6 per 100,000** in 2023 (240 cases), a fall of
**62%**. The rate was broadly flat until about 2009 and has declined
steadily since. Notifications track the estimate closely, because WHO
assumes a constant case detection rate of 87% for Ireland. The small
rise in 2023 after the 2020–2022 low is consistent with the
post-pandemic rebound seen across Europe.

## Ireland compared with the EU/EEA

<img src="output/figures/fig2_ireland_vs_europe.svg" alt="" style="display: block; margin: auto;" />

In 2023, Ireland’s estimated incidence (4.6/100,000) was below both the
EU/EEA median (5.2) and the pooled EU/EEA rate (8.4). It ranked **10 of
29** from lowest to highest. The pooled rate is higher than the median
because a few populous, higher-incidence countries (notably Romania and
Poland) carry much of the absolute burden.

<img src="output/figures/fig3_map_incidence.svg" alt="" style="display: block; margin: auto;" />

## Annual percent change (APC) by country

<img src="output/figures/fig4_apc_forest.svg" alt="" style="display: block; margin: auto;" />

Over 2000–2023, Ireland’s incidence rate had an APC of **-4.2% (95% CI
-4.8 to -3.5)**. For the EU/EEA as a whole (pooled), the APC was **-4.8%
(95% CI -5.1 to -4.5)**. Since 2015, Ireland’s decline has sped up, to
an APC of **-6.9% (95% CI -8.6 to -5.2)**. Note that the wide intervals
for small countries (e.g. Iceland, Malta, Luxembourg) reflect small case
numbers.

## Progress towards the End TB Strategy milestones

<img src="output/figures/fig5_endtb_progress.svg" alt="" style="display: block; margin: auto;" />

Between 2015 and 2023, Ireland’s estimated incidence rate fell by
**36%**, so it **passed the 2020 milestone (−20%)**. It still needs to
fall from 4.6 to about 3.6 per 100,000 to reach the 2025 milestone
(−50%). Across the EU/EEA, **22 of 29** countries had passed the 2020
incidence milestone and **5** had already passed the 2025 one by 2023.

For deaths, Ireland’s estimate changed by +11% (19 → 21). However, the
WHO mortality rate estimate for Ireland is the same in every year from
2015 onwards (0.41 per 100,000); only the population changes. This
suggests it is carried forward rather than re-estimated each year, so it
should not be over-interpreted (see Limitations).

## The COVID-19 dip in TB notifications

<img src="output/figures/fig6_covid_notifications.svg" alt="" style="display: block; margin: auto;" />

In 2020, notified TB cases in the EU/EEA as a whole (28 countries with
complete data; Latvia excluded) were **24% below** the number expected
from the 2015–2019 trend (observed/expected = 0.76). For Ireland, 2020
notifications were 11% below expected (O/E = 0.89). However, Ireland’s
notifications had already dropped below the trend line in 2019 (O/E =
0.93), and with only about 250 cases a year the confidence band is wide.
The Irish data therefore cannot separate a pandemic effect from a
continuing decline. At the European level, fewer notifications during
the pandemic probably reflect disrupted diagnosis and care-seeking as
well as reduced transmission. Pooled notifications stayed low in 2021
and had returned to about the expected level by 2023. That fits with
some delayed diagnoses being caught up, though it does not prove it.

## Summary table

| Country        |  2000 | 2015 | 2023 | % change 2015–2023 | APC 2000–2023 (95% CI) |
|:---------------|------:|-----:|-----:|:-------------------|:-----------------------|
| Norway         |   5.7 |  6.3 |  2.9 | -54%               | -3.2 (-4.5, -1.8)      |
| Iceland        |   5.3 |  2.4 |  3.2 | +33%               | -1.2 (-3.2, 0.8)       |
| Finland        |  12.0 |  5.6 |  3.4 | -39%               | -4.5 (-5.2, -3.8)      |
| Croatia        |  43.0 | 13.0 |  3.5 | -73%               | -8.7 (-9.3, -8.0)      |
| Denmark        |  13.0 |  6.5 |  3.6 | -45%               | -4.0 (-4.7, -3.4)      |
| Sweden         |   5.4 |  9.2 |  3.7 | -60%               | -0.8 (-2.3, 0.6)       |
| Slovakia       |  22.0 |  6.5 |  4.3 | -34%               | -8.4 (-9.1, -7.8)      |
| Italy          |   7.0 |  6.6 |  4.4 | -33%               | -2.2 (-3.0, -1.3)      |
| Netherlands    |   8.9 |  5.7 |  4.5 | -21%               | -3.7 (-4.1, -3.3)      |
| **Ireland**    |  12.0 |  7.2 |  4.6 | -36%               | -4.2 (-4.8, -3.5)      |
| Slovenia       |  21.0 |  7.2 |  4.6 | -36%               | -7.2 (-7.6, -6.8)      |
| Czechia        |  16.0 |  5.6 |  4.8 | -14%               | -6.1 (-6.8, -5.5)      |
| Germany        |  12.0 |  7.6 |  4.8 | -37%               | -2.7 (-3.6, -1.7)      |
| Austria        |  17.0 |  7.5 |  5.2 | -31%               | -5.2 (-5.6, -4.8)      |
| Greece         |   7.5 |  4.7 |  5.2 | +11%               | -2.7 (-3.6, -1.8)      |
| Cyprus         |   4.0 |  5.9 |  5.5 | -7%                | 1.7 (0.3, 3.1)         |
| Hungary        |  35.0 | 10.0 |  5.9 | -41%               | -8.6 (-9.2, -8.0)      |
| Spain          |  22.0 |  9.9 |  5.9 | -40%               | -5.0 (-5.8, -4.2)      |
| Luxembourg     |  12.0 |  6.1 |  7.3 | +20%               | -1.7 (-3.0, -0.4)      |
| Belgium        |  14.0 |  9.5 |  7.5 | -21%               | -2.6 (-2.9, -2.2)      |
| United Kingdom |  12.0 | 10.0 |  7.6 | -24%               | -2.7 (-3.7, -1.8)      |
| Estonia        |  65.0 | 18.0 |  8.2 | -54%               | -8.2 (-8.5, -7.9)      |
| France         |  12.0 |  8.4 |  8.3 | -1%                | -1.9 (-2.2, -1.5)      |
| Poland         |  33.0 | 19.0 | 10.0 | -47%               | -4.5 (-5.1, -3.9)      |
| Malta          |   4.6 |  8.3 | 15.0 | +81%               | 5.7 (3.3, 8.1)         |
| Bulgaria       |  52.0 | 28.0 | 16.0 | -43%               | -5.6 (-6.3, -4.8)      |
| Latvia         |  96.0 | 41.0 | 16.0 | -61%               | -7.0 (-7.6, -6.4)      |
| Portugal       |  47.0 | 23.0 | 16.0 | -30%               | -5.1 (-5.4, -4.8)      |
| Lithuania      |  87.0 | 55.0 | 28.0 | -49%               | -4.3 (-5.1, -3.6)      |
| Romania        | 143.0 | 82.0 | 55.0 | -33%               | -5.2 (-5.7, -4.7)      |

Table 1. Estimated TB incidence per 100,000, EU/EEA and UK

# Discussion

**Key findings.**

- Ireland is a low-incidence country whose TB rate has roughly halved
  since 2010. It reached 4.6 per 100,000 in 2023, among the lower rates
  in the EU/EEA.
- The decline since 2015 is enough to pass the End TB 2020 milestone but
  not yet the 2025 milestone.
- The EU/EEA still has a strong east–west gradient: Romania and
  Lithuania have rates several times higher than Western European
  countries.
- Across the EU/EEA, TB notifications fell sharply in 2020, which is
  consistent with pandemic disruption to health services. Ireland’s
  numbers are too small to show a clear separate effect.

**Limitations.**

1.  *Modelled estimates.* WHO incidence and mortality figures are
    estimates, not observed counts. For high-income countries they are
    largely derived from notifications with an assumed case detection
    rate (fixed at 87% for Ireland). They are therefore not independent
    of surveillance.
2.  *Rounding.* WHO rounds published estimates to two significant
    figures. For small countries this adds noise to both the counts used
    in the models and the APCs.
3.  *Mortality.* Ireland’s mortality rate estimate is constant from 2015
    onwards, so trends in deaths cannot be reliably assessed from this
    source. Vital registration data from the CSO would be better.
4.  *Ecological, national-level data.* In low-incidence countries, much
    TB occurs in specific groups (e.g. people born in high-incidence
    countries, people experiencing homelessness, older adults). National
    rates cannot show these subgroup trends.
5.  *Linear trend assumption.* A single APC can hide changes in
    direction. A joinpoint (segmented) regression would identify when
    trends changed.

**Possible extensions.**

- Fit joinpoint models (`segmented` package) to find break-points in
  each country’s trend.
- Bring in HPSC (Ireland) or ECDC surveillance data broken down by age,
  sex and country of birth.
- Repeat the analysis for TB mortality using Eurostat/CSO cause-of-death
  data.

# Reproducibility

Run `source("run_all.R")` from the project root to rebuild everything
(data → figures → this report).

    ## R version 4.5.3 (2026-03-11)
    ## Platform: x86_64-conda-linux-gnu
    ## Running under: Ubuntu 24.04.5 LTS
    ## 
    ## Matrix products: default
    ## BLAS/LAPACK: /home/claude/renv/lib/libopenblasp-r0.3.34.so;  LAPACK version 3.12.0
    ## 
    ## locale:
    ##  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8       
    ##  [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8   
    ##  [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C          
    ## [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
    ## 
    ## time zone: Europe/London
    ## tzcode source: system (glibc)
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## other attached packages:
    ##  [1] rnaturalearth_1.2.0 sf_1.1-3            gt_1.4.0           
    ##  [4] patchwork_1.3.2     ggrepel_0.9.8       scales_1.4.0       
    ##  [7] lubridate_1.9.5     forcats_1.0.1       stringr_1.6.0      
    ## [10] purrr_1.2.2         tidyr_1.3.2         tibble_3.3.1       
    ## [13] ggplot2_4.0.5       tidyverse_2.0.0     dplyr_1.2.1        
    ## [16] here_1.0.2          readr_2.2.0        
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] gtable_0.3.6       xfun_0.61          tzdb_0.5.0         vctrs_0.7.3       
    ##  [5] tools_4.5.3        generics_0.1.4     curl_8.2.0         parallel_4.5.3    
    ##  [9] proxy_0.4-29       pkgconfig_2.0.3    KernSmooth_2.23-27 RColorBrewer_1.1-3
    ## [13] S7_1.0.1           lifecycle_1.0.5    compiler_4.5.3     farver_2.1.2      
    ## [17] textshaping_1.1.0  htmltools_0.5.9    class_7.3-24       yaml_2.3.12       
    ## [21] pillar_1.11.1      crayon_1.5.3       classInt_0.4-11    tidyselect_1.2.1  
    ## [25] digest_0.6.39      stringi_1.8.9      labeling_0.4.3     rprojroot_2.1.1   
    ## [29] fastmap_1.2.0      grid_4.5.3         cli_3.6.6          magrittr_2.0.5    
    ## [33] utf8_1.2.6         e1071_1.7-17       withr_3.0.3        bit64_4.8.6       
    ## [37] timechange_0.4.0   rmarkdown_2.32     bit_4.6.0          ragg_1.5.2        
    ## [41] hms_1.1.4          evaluate_1.0.5     knitr_1.52         rlang_1.3.0       
    ## [45] Rcpp_1.1.2         glue_1.8.1         DBI_1.4.0          xml2_1.6.0        
    ## [49] svglite_2.2.2      vroom_1.7.1        R6_2.6.1           systemfonts_1.3.4 
    ## [53] fs_2.1.0           units_1.0-1
