# =============================================================================
# functions.R  -  helper functions used in the report
# =============================================================================

#' Annual percent change (APC) in a rate, from a log-linear count model
#'
#' Fits  log(E[cases]) = b0 + b1 * year + log(population)
#' with a quasi-Poisson GLM (allows for over-dispersion). The population term
#' is an OFFSET, so the model is really a model of the RATE.
#' APC = (exp(b1) - 1) * 100, i.e. the average % change in the rate per year.
#'
#' @param df     data for ONE country (or a pooled group)
#' @param count  name of the count column (string)
#' @param pop    name of the population column (string)
#' @return one-row tibble: apc, apc_lo, apc_hi (95% Wald CI), dispersion
fit_apc <- function(df, count = "inc_num", pop = "pop") {
  df <- df[!is.na(df[[count]]) & df[[count]] > 0, ]
  fml <- stats::as.formula(paste0(count, " ~ year + offset(log(", pop, "))"))
  fit <- stats::glm(fml, family = stats::quasipoisson(link = "log"), data = df)

  b  <- stats::coef(fit)[["year"]]
  se <- sqrt(diag(stats::vcov(fit)))[["year"]]   # already scaled by dispersion

  tibble::tibble(
    apc        = (exp(b) - 1) * 100,
    apc_lo     = (exp(b - 1.96 * se) - 1) * 100,
    apc_hi     = (exp(b + 1.96 * se) - 1) * 100,
    dispersion = summary(fit)$dispersion,
    n_years    = nrow(df)
  )
}

#' Expected vs observed counts after a cut-off year
#'
#' Fits the pre-period trend (e.g. 2015-2019), projects it forward, and
#' returns observed, expected and the observed/expected ratio for each year.
#' Used to estimate the COVID-19 drop in TB notifications.
expected_vs_observed <- function(df, count = "notif_num", pop = "pop",
                                 fit_years = 2015:2019) {
  train <- df[df$year %in% fit_years & !is.na(df[[count]]), ]
  fml   <- stats::as.formula(paste0(count, " ~ year + offset(log(", pop, "))"))
  fit   <- stats::glm(fml, family = stats::quasipoisson(link = "log"), data = train)

  pred <- stats::predict(fit, newdata = df, type = "link", se.fit = TRUE)
  df |>
    dplyr::mutate(
      observed    = .data[[count]],
      expected    = exp(pred$fit),
      expected_lo = exp(pred$fit - 1.96 * pred$se.fit),
      expected_hi = exp(pred$fit + 1.96 * pred$se.fit),
      obs_exp     = observed / expected
    )
}

#' Consistent ggplot theme for the project
theme_tb <- function(base_size = 11) {
  ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      plot.title       = ggplot2::element_text(face = "bold"),
      plot.title.position = "plot",
      plot.caption     = ggplot2::element_text(colour = "grey40", hjust = 0),
      plot.caption.position = "plot",
      panel.grid.minor = ggplot2::element_blank(),
      legend.position  = "top"
    )
}

# Colours: Ireland stands out, everyone else recedes
col_ireland <- "#1B7837"   # green
col_uk      <- "#762A83"   # purple
col_other   <- "grey75"
col_median  <- "grey20"
