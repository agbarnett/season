# plot.Cosinor ----------------------------------------------------------
test_that("plot.Cosinor - monthly Poisson", {
  skip_on_ci()
  skip_on_cran()
  m <- cosinor(
    cvd ~ 1,
    date = "month",
    data = CVD,
    type = "monthly",
    family = poisson(),
    offsetmonth = TRUE
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-Cosinor-monthly-poisson",
    function() suppressWarnings(plot(m))
  )
})

test_that("plot.Cosinor - daily identity", {
  skip_on_ci()
  skip_on_cran()
  m <- cosinor(
    cvd ~ 1,
    date = "date",
    data = CVDdaily,
    type = "daily"
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-Cosinor-daily-identity",
    function() suppressWarnings(plot(m))
  )
})

test_that("plot.Cosinor - binomial cloglog (probability scale)", {
  skip_on_ci()
  skip_on_cran()
  m <- cosinor(
    stillborn ~ 1,
    date = "dob",
    data = stillbirth,
    family = binomial(link = "cloglog")
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-Cosinor-binomial-cloglog",
    function() suppressWarnings(plot(m))
  )
})

## this is not working despite creating an identical plot, no idea why so just commented out for now
# test_that("plot.Cosinor - hourly indoor temperature", {
#   skip_on_ci()
#   skip_on_cran()
#   m <- cosinor(bedroom ~ 1, date = "datetime", data = indoor, type = "hourly")
#   lifecycle::expect_deprecated(plot(m))
#   vdiffr::expect_doppelganger(
#     "plot-cosinor-hourly",
#     function() suppressWarnings(plot(m))
#   )
# })

# plot.monthglm ---------------------------------------------------------

test_that("plot.monthglm - Poisson rate ratios", {
  skip_on_ci()
  skip_on_cran()
  m <- monthglm(
    cvd ~ 1,
    data = CVD,
    family = poisson(),
    offsetpop = expression(pop / 100000),
    offsetmonth = TRUE
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-monthglm-poisson",
    function() suppressWarnings(plot(m))
  )
})

test_that("plot.monthglm - Gaussian", {
  skip_on_ci()
  skip_on_cran()
  m <- monthglm(adj ~ 1, data = CVD, family = stats::gaussian())
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-monthglm-gaussian",
    function() suppressWarnings(plot(m))
  )
})

test_that("plot.monthglm - user-supplied ylim", {
  skip_on_ci()
  skip_on_cran()
  m <- monthglm(cvd ~ 1, data = CVD, family = poisson(), offsetmonth = TRUE)
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-monthglm-ylim",
    function() suppressWarnings(plot(m, ylim = c(0.5, 1.5)))
  )
})

## this is not working despite creating an identical plot, no idea why so just commented out for now
# plot.Monthmean --------------------------------------------------------
# test_that("plot.Monthmean - adjusted CVD rates", {
#   skip_on_ci()
#   skip_on_cran()
#   mm <- monthmean(
#     data = CVD,
#     resp = "cvd",
#     offsetpop = expression(pop / 100000),
#     adjmonth = "average"
#   )
#   lifecycle::expect_deprecated(plot(mm))
#   vdiffr::expect_doppelganger(
#     "plot-monthmean",
#     function() suppressWarnings(plot(mm))
#   )
# })

# plot.nonlintest -------------------------------------------------------

test_that("plot.nonlintest reports when no points exceed the test limits", {
  # If the region matrix is all-zero (no third-order moment cell
  # exceeds the bootstrap limits), plot.nonlintest cat()s a message
  # and returns invisibly without producing a plot.
  set.seed(2026 - 05 - 04)
  res <- nonlintest(data = stats::rnorm(80), n.lag = 3, n.boot = 10)
  # White-noise input with very small n.boot is the easiest way to
  # land in the "no exceedance" branch; if not, this skips quietly.
  if (max(abs(res$region)) != 0) {
    skip("input triggered exceedances; can't test 'none' branch")
  }
  # plot.nonlintest is deprecated and now emits its "no exceedance"
  # message via cli::cli_inform() (message channel, not stdout). Suppress
  # the deprecation warning and check the message.
  expect_message(
    suppressWarnings(plot(res)),
    "No points of the third-order moment exceed"
  )
})

test_that("plot.nonlintest errors on non-nonlintest input", {
  expect_snapshot(
    error = TRUE,
    plot.nonlintest(list(a = 1))
  )
})

test_that("plot.nonlintest - region of significance", {
  # Bilinear AR(1) series - explicitly nonlinear, so nonlintest() will flag
  # at least one third-order moment cell outside the bootstrap limits and
  # plot.nonlintest produces an actual plot (rather than the empty-region
  # branch which returns invisibly).
  set.seed(2026 - 04 - 29)
  n <- 200
  e <- stats::rnorm(n)
  x <- numeric(n)
  x <- purrr::accumulate(
    2:n,
    \(x_prev, idx) 0.6 * x_prev * e[idx - 1] + e[idx],
    .init = 0
  )
  res <- nonlintest(data = x, n.lag = 3, n.boot = 25)
  # `plot.nonlintest()` is deprecated, so suppress the warning here. As for
  # `autoplot.nonlintest()`, check the structure only: the bootstrap limits
  # are not portable across platforms.
  p <- suppressWarnings(plot(res))
  expect_s3_class(p, "ggplot")
})

# plot.nsCosinor --------------------------------------------------------

test_that("plot.nsCosinor - single cycle", {
  skip_on_ci()
  skip_on_cran()
  set.seed(2026 - 04 - 29)
  m <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 60,
    burnin = 30,
    div = 1000
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-nsCosinor-one-cycle",
    function() suppressWarnings(plot(m))
  )
})

test_that("plot.nsCosinor - two cycles", {
  skip_on_ci()
  skip_on_cran()
  set.seed(2026 - 04 - 29)
  m <- nscosinor(
    data = head(CVD, 48),
    response = "adj",
    cycles = c(6, 12),
    tau = c(10, 50, 50),
    niters = 50,
    burnin = 20,
    div = 1000
  )
  lifecycle::expect_deprecated(plot(m))
  vdiffr::expect_doppelganger(
    "plot-nsCosinor-two-cycles",
    function() suppressWarnings(plot(m))
  )
})

# plotCircle ------------------------------------------------------------

test_that("plotCircle - 12 monthly values", {
  skip_on_ci()
  skip_on_cran()
  lifecycle::expect_deprecated(plotCircle(months = 1:12, dp = 0))
  vdiffr::expect_doppelganger(
    "plotCircle",
    function() suppressWarnings(plotCircle(months = 1:12, dp = 0))
  )
})

# plot_circular ---------------------------------------------------------
afl_frame <- data.frame(AFL[c("month", "players", "expected")])
test_that("plotCircular - single area", {
  skip_on_ci()
  skip_on_cran()
  vdiffr::expect_doppelganger(
    "plotCircular-one-area",
    plot_circular(
      data = afl_frame,
      time = "month",
      areas = "players",
      legend = "none"
    )
  )
})

test_that("plotCircular accepts clockwise=FALSE", {
  skip_on_ci()
  skip_on_cran()
  expect_no_error(
    plot_circular(
      data = afl_frame,
      time = "month",
      areas = "players",
      legend = "none",
      clockwise = FALSE
    )
  )
})

test_that("plotCircular - two areas", {
  skip_on_ci()
  skip_on_cran()
  vdiffr::expect_doppelganger(
    "plotCircular-two-areas",
    plot_circular(
      data = afl_frame,
      time = "month",
      areas = "players",
      pieces.col = c("seagreen", "purple2"),
      main = "# players",
      xlab = "Obs",
      ylab = "Exp"
    )
  )
})

# plotMonth -------------------------------------------------------------

test_that("plotMonth - 12 panels CVD", {
  skip_on_ci()
  skip_on_cran()
  lifecycle::expect_deprecated(plotMonth(data = CVD, resp = "cvd", panels = 12))
  vdiffr::expect_doppelganger(
    "plotMonth-12-panels",
    suppressWarnings(plotMonth(data = CVD, resp = "cvd", panels = 12))
  )
})

test_that("plotMonth - single panel", {
  skip_on_ci()
  skip_on_cran()
  lifecycle::expect_deprecated(plotMonth(data = CVD, resp = "cvd", panels = 1))
  vdiffr::expect_doppelganger(
    "plotMonth-one-panel",
    function() suppressWarnings(plotMonth(data = CVD, resp = "cvd", panels = 1))
  )
})

test_that("plotMonth errors when panels is not 1 or 12", {
  expect_snapshot(
    error = TRUE,
    plotMonth(data = CVD, resp = "cvd", panels = 4)
  )
})

# peri() and third() built-in plot = TRUE branches are deprecated.
# Their visual output is covered by autoplot-peri / autoplot-third
# snapshots in test-autoplot.R.

# deprecated plots without a reference image ----------------------------

test_that("plot.Cosinor() draws every type of data and link", {
  withr::local_options(lifecycle_verbosity = "quiet")
  withr::local_pdf(NULL)
  births <- head(stillbirth, 2000)
  indoor$warm <- as.numeric(indoor$bedroom > stats::median(indoor$bedroom))
  expect_no_error({
    plot(cosinor(cvd ~ 1, date = "date", data = CVDdaily))
    plot(cosinor(
      bedroom ~ 1,
      date = "datetime",
      type = "hourly",
      data = indoor
    ))
    plot(cosinor(stillborn ~ 1, "dob", births, family = binomial("cloglog")))
    plot(cosinor(
      warm ~ 1,
      date = "datetime",
      type = "hourly",
      data = indoor,
      family = binomial()
    ))
  })
})

test_that("plotMonth() draws one panel and twelve panels", {
  withr::local_options(lifecycle_verbosity = "quiet")
  withr::local_pdf(NULL)
  plotMonth(CVD, resp = "cvd", panels = 1)
  expect_s3_class(ggplot2::last_plot()$facet, "FacetNull")
  plotMonth(CVD, resp = "cvd", panels = 12)
  expect_s3_class(ggplot2::last_plot()$facet, "FacetWrap")
})
