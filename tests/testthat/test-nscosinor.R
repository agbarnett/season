# nscosinor is MCMC-based and slow. Tests use tiny niters to verify
# input validation and output structure — not MCMC convergence.

test_that("nscosinor rejects malformed inputs", {
  expect_snapshot(
    error = TRUE,
    nscosinor(
      data = data.frame(adj = 1:24),
      response = "adj",
      cycles = 12,
      tau = c(10, 50)
    )
  )
  expect_snapshot(
    error = TRUE,
    nscosinor(data = CVD, response = "adj", cycles = 12, tau = 10)
  )
  expect_snapshot(
    error = TRUE,
    nscosinor(data = CVD, response = "adj", cycles = 0, tau = c(10, 50))
  )
  expect_snapshot(
    error = TRUE,
    nscosinor(
      data = CVD,
      response = "adj",
      cycles = 12,
      tau = c(10, 50),
      niters = 10,
      burnin = 100
    )
  )

  cvd_na <- CVD
  cvd_na$adj[1] <- NA
  expect_snapshot(
    error = TRUE,
    nscosinor(data = cvd_na, response = "adj", cycles = 12, tau = c(10, 50))
  )
})

test_that("nscosinor returns mean that is between lower and upper bounds", {
  set.seed(2026 - 05 - 18)
  res <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 60,
    burnin = 30,
    div = 1000
  )

  is_between <- function(x, lower, upper) {
    (x >= lower) & (x <= upper)
  }

  fitted_btn <- with(res$fitted.values, is_between(mean, lower, upper))
  expect_all_true(fitted_btn)

  oseason_btn <- with(res$oseason, is_between(mean, lower, upper))
  expect_all_true(oseason_btn)

  season_btn <- with(res$season, is_between(mean, lower, upper))
  expect_all_true(season_btn)

  trend_btn <- with(res$trend, is_between(mean, lower, upper))
  expect_all_true(trend_btn)
})

test_that("nscosinor returns an nsCosinor object with the documented fields", {
  set.seed(2026 - 04 - 29)
  res <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 60,
    burnin = 30,
    div = 1000
  )
  expect_s3_class(res, "nsCosinor")
  expect_named(
    res,
    c(
      "call",
      "time",
      "trend",
      "season",
      "oseason",
      "fitted.values",
      "residuals",
      "n",
      "chains",
      "cycles"
    )
  )
  expect_identical(res$n, 60L)
})

test_that("nscosinor MCMC chain has the expected dimensions and names", {
  # The chain is a coda::mcmc with (niters - burnin) rows and
  # 1 + 3 * length(cycles) columns: std.error, std.season*, phase*, amplitude*.
  set.seed(2026 - 04 - 29)
  n_iter <- 50L
  burn_in <- 20L
  res <- nscosinor(
    data = head(CVD, 48),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = n_iter,
    burnin = burn_in,
    div = 1000
  )
  expect_s3_class(res$chains, "mcmc")
  expect_identical(dim(res$chains), c(n_iter - burn_in, 4L))
  expect_identical(
    colnames(res$chains),
    c("std.error", "std.season1", "phase1", "amplitude1")
  )
})

test_that("nscosinor handles two seasonal cycles", {
  set.seed(2026 - 04 - 29)
  cycle_vec <- c(6, 12)
  res <- nscosinor(
    data = head(CVD, 48),
    response = "adj",
    cycles = cycle_vec,
    tau = c(10, 50, 50),
    niters = 50,
    burnin = 20,
    div = 1000
  )
  expect_identical(res$cycles, cycle_vec)
  expect_identical(ncol(res$chains), as.integer(1 + 3 * 2))
  expect_identical(ncol(res$season), as.integer(3 * 2))
  # expect that we get back 2 sets of columns
  expect_identical(ncol(res$season), as.integer(length(cycle_vec) * 3))

  # Verify structure and well-formedness.
  season <- res$season
  expect_identical(dim(season), c(nrow(head(CVD, 48)), 6L))
  expect_true(all(is.finite(unlist(season))))

  # `season` columns repeat (mean, lower, upper) per cycle, so every
  # 3rd column starting at 1/2/3 is a mean/lower/upper. Flatten and
  # check all means are bracketed by their CI in one expectation.
  means <- unlist(season[, seq(1, ncol(season), by = 3)])
  lowers <- unlist(season[, seq(2, ncol(season), by = 3)])
  uppers <- unlist(season[, seq(3, ncol(season), by = 3)])
  expect_all_true(means >= lowers & means <= uppers)
})


test_that("nscosinor works appropriately for different year/month columns", {
  CVD_diff <- CVD
  names(CVD_diff) <- c(
    "yr",
    "mn",
    "yrmon",
    "cvd",
    "tmpd",
    "pop",
    "ndaysmonth",
    "adj"
  )

  set.seed(2026 - 06 - 16)
  res_yrmn <- nscosinor(
    data = head(CVD_diff, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 60,
    burnin = 30,
    div = 1000,
    year_col = "yr",
    month_col = "mn"
  )

  set.seed(2026 - 06 - 16)
  res_og <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 60,
    burnin = 30,
    div = 1000
  )

  expect_equal(res_yrmn$trend, res_og$trend)
  expect_equal(res_yrmn$season, res_og$season)
  expect_equal(res_yrmn$oseason, res_og$oseason)
  expect_equal(res_yrmn$fitted.values, res_og$fitted.values)
})

test_that("nscosinor fails when year/month columns don't exist", {
  expect_snapshot(
    error = TRUE,
    nscosinor(
      data = head(CVD, 60),
      response = "adj",
      cycles = 12,
      tau = c(10, 50),
      niters = 60,
      burnin = 30,
      div = 1000,
      year_col = "yr",
      month_col = "mn"
    )
  )
})

test_that("season-vignette computes nscosinor amplitude and phase dynamically", {
  skip_if_not_installed("knitr")
  vignette_candidates <- c(
    testthat::test_path("..", "..", "vignettes", "season-vignette.Rmd"),
    system.file("doc", "season-vignette.Rmd", package = "season")
  )
  vignette_path <- vignette_candidates[file.exists(vignette_candidates)][1]
  skip_if(
    is.na(vignette_path) || !nzchar(vignette_path),
    "season-vignette.Rmd source not found"
  )

  lines <- readLines(vignette_path, warn = FALSE)
  start_idx <- grep("^## Non-stationary seasonal patterns", lines)
  end_idx <- grep("^## Testing for non-linearity in time series", lines)
  expect_length(start_idx, 1L)
  expect_length(end_idx, 1L)

  section <- lines[start_idx:(end_idx - 1L)]
  section_text <- paste(section, collapse = "\n")

  expect_no_match(section_text, "amplitude is 207|from 182 to 232")
  expect_no_match(section_text, "0\\.6952055|0\\.5732958|0\\.8216251")
  expect_match(section_text, "amplitude is `r [^`]+`")

  fast_section <- sub("niters = 2000", "niters = 40", section, fixed = TRUE)
  fast_section <- sub("burnin = 500", "burnin = 10", fast_section, fixed = TRUE)

  tmp_dir <- withr::local_tempdir()
  withr::local_dir(tmp_dir)
  knit_env <- new.env(parent = globalenv())
  rendered <- knitr::knit(
    text = fast_section,
    envir = knit_env,
    quiet = TRUE
  )

  s <- summary(knit_env$ns.season)
  expected_amp <- round(s$stats$ampstats)
  expected_phase <- round(
    invyrfraction(
      s$stats$phasestats / (2 * pi),
      type = "monthly",
      text = FALSE
    ),
    2
  )

  expect_match(
    rendered,
    sprintf(
      "The estimated mean amplitude is %s, so on average there.* %s extra deaths",
      expected_amp[1],
      expected_amp[1]
    )
  )
  expect_match(
    rendered,
    sprintf(
      "from %s to %s monthly deaths\\.",
      expected_amp[2],
      expected_amp[3]
    )
  )
  expect_match(
    rendered,
    sprintf("Mean phase = %s months\\.", expected_phase[1])
  )
  expect_match(
    rendered,
    sprintf("Lower 95%% interval = %s months\\.", expected_phase[2])
  )
  expect_match(
    rendered,
    sprintf("Upper 95%% interval = %s months\\.", expected_phase[3])
  )
})

test_that("nscosinor() aligns fitted values with the observations", {
  set.seed(1)
  n <- 120
  dat <- data.frame(y = 10 * cos(2 * pi * (1:n) / 12) + rnorm(n, sd = 0.5))
  fit <- nscosinor(
    data = dat,
    response = "y",
    cycles = 12,
    niters = 300,
    burnin = 100,
    tau = c(10, 50),
    div = 1000,
    monthly = FALSE
  )
  # the noise has a standard deviation of 0.5
  expect_lt(sqrt(mean(fit$residuals^2)), 1)
  # the first peak is observation 12, 11 steps after observation 1
  phase <- summary(fit)$stats$phasestats[1] %% (2 * pi)
  expect_equal(phase, 2 * pi * 11 / 12, tolerance = 0.02)
})

test_that("nscosinor() gives the same chain on every platform", {
  set.seed(2026 - 12 - 26)
  fit <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = c(6, 12),
    tau = c(10, 50, 50),
    niters = 80,
    burnin = 20,
    div = 1000
  )
  expect_equal(
    colMeans(fit$chains),
    c(
      std.error = 90.67510469,
      std.season1 = 0.144278388,
      std.season2 = 0.3731504874,
      phase1 = 2.548111016,
      phase2 = 0.2740030762,
      amplitude1 = 81.94749619,
      amplitude2 = 218.4709604
    ),
    tolerance = 1e-6
  )
})

test_that("nscosinor() excludes the burn-in from the trend and season", {
  set.seed(1)
  fit <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = 80,
    burnin = 20,
    div = 1000
  )
  expect_equal(fit$trend$mean + fit$oseason$mean, fit$fitted.values$mean)
  expect_equal(fit$season$mean, fit$oseason$mean)
})

test_that("nscosinor() accepts a linear trend (tau[1] = 0)", {
  # The trend states then have no noise and a singular covariance matrix.
  set.seed(1)
  fit <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(0, 50),
    niters = 80,
    burnin = 20,
    div = 1000
  )
  expect_true(all(is.finite(fit$chains)))
})

test_that("draw_mvnorm() draws with the requested mean and covariance", {
  set.seed(1)
  sigma <- matrix(c(4, 1.5, 1.5, 1), 2)
  draws <- replicate(2e4, draw_mvnorm(c(10, -5), sigma))
  expect_equal(rowMeans(draws), c(10, -5), tolerance = 0.01)
  expect_equal(stats::cov(t(draws)), sigma, tolerance = 0.05)
  # singular: both elements move together
  draw <- draw_mvnorm(c(0, 0), matrix(1, 2, 2))
  expect_equal(draw[[1]], draw[[2]])
})
