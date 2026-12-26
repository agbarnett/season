# Each summary method assembles a class-specific list, then dispatches
# to its print method. The shape and printed form are exactly what users
# see, so snapshots are the right tool for verification.

test_that("summary.Cosinor builds the documented summary.Cosinor object", {
  m <- cosinor(
    cvd ~ 1,
    date = "month",
    data = CVD,
    type = "monthly",
    family = poisson(),
    offsetmonth = TRUE
  )
  s <- summary(m)
  expect_s3_class(s, "summary.Cosinor")
  expect_snapshot(s)
})

test_that("summary.Cosinor errors on non-Cosinor input", {
  expect_snapshot(
    error = TRUE,
    summary.Cosinor(list(a = 1))
  )
})

test_that("summary.Cosinor reports stillbirth amplitude on probability scale", {
  # Book p.80: cloglog cosinor on stillbirth gives an amplitude of
  # 0.0012 on the probability scale, peak probability of stillbirth on
  # January 27 (= 0.0070), low on July 29 (= 0.0047). The peak/low
  # probabilities are six months apart by construction.
  m <- cosinor(
    stillborn ~ 1,
    date = "dob",
    data = stillbirth,
    family = binomial(link = "cloglog")
  )
  s <- summary(m)
  expect_equal(s$amp, 0.0012, tolerance = 1e-2)
  expect_identical(s$amp.scale, "(probability scale)")
  expect_match(s$phase, "January.*27|27.*January")
  expect_match(s$lphase, "July.*29|29.*July")
  expect_true(s$significant)
})

test_that("summary.monthglm builds the documented summary.monthglm object", {
  m <- monthglm(
    cvd ~ 1,
    data = CVD,
    family = poisson(),
    offsetpop = expression(pop / 100000),
    offsetmonth = TRUE
  )
  s <- summary(m)
  expect_s3_class(s, "summary.monthglm")
  expect_snapshot(round(s$month.ests, 4))
})

test_that("summary.monthglm picks the right month.effect label per family", {
  # poisson -> "RR" (rate ratios)
  # binomial -> "OR" (odds ratios)
  # gaussian -> "".
  CVD$success <- CVD$cvd
  CVD$failure <- CVD$ndaysmonth * 100 - CVD$cvd

  expect_identical(
    summary(monthglm(cvd ~ 1, data = CVD, family = poisson()))$month.effect,
    "RR"
  )
  expect_identical(
    summary(monthglm(
      cbind(success, failure) ~ 1,
      data = CVD,
      family = binomial()
    ))$month.effect,
    "OR"
  )
  expect_identical(
    summary(monthglm(
      adj ~ 1,
      data = CVD,
      family = stats::gaussian()
    ))$month.effect,
    ""
  )
})

test_that("summary.monthglm errors on non-monthglm input", {
  expect_snapshot(
    error = TRUE,
    summary.monthglm(list(a = 1))
  )
})

test_that("summary.nsCosinor builds the documented summary.nsCosinor object", {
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
  s <- summary(m)
  expect_s3_class(s, "summary.nsCosinor")
  expect_named(s, c("cycles", "niters", "burnin", "tau", "stats"))
  expect_named(s$stats, c("errorstats", "wstats", "ampstats", "phasestats"))
})

test_that("summary.nsCosinor errors on non-nsCosinor input", {
  expect_snapshot(
    error = TRUE,
    summary.nsCosinor(list(a = 1))
  )
})

test_that("summary.nsCosinor handles multiple seasonal cycles", {
  # When length(cycles) >= 2, wstats / ampstats / phasestats become
  # k-row matrices rather than scalars. This exercises the k>=2 branch.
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
  s <- summary(m)
  expect_identical(s$cycles, c(6, 12))
  expect_identical(dim(s$stats$wstats), c(2L, 3L))
  expect_identical(dim(s$stats$ampstats), c(2L, 3L))
  expect_identical(dim(s$stats$phasestats), c(2L, 3L))
})

test_that("summary.casecross prints a structured report", {
  m <- casecross(
    cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
    data = subset(CVDdaily, date <= as.Date("1987-12-31"))
  )
  expect_snapshot(summary(m))
})

test_that("summary.casecross errors on non-casecross input", {
  expect_snapshot(
    error = TRUE,
    summary.casecross(list(a = 1))
  )
})

test_that("summary.Cosinor() gives the peak and trough for cycles > 1", {
  dat <- data.frame(month = rep(1:12, 4))
  # two cycles per year, peaks in March and September
  dat$y <- 10 + cos(2 * pi * 2 * (dat$month - 3) / 12)
  fit <- cosinor(
    y ~ 1,
    date = "month",
    data = dat,
    type = "monthly",
    cycles = 2,
    text = FALSE
  )
  s <- summary(fit)
  expect_equal(s$phase, 3)
  expect_equal(s$lphase, 6)
})

test_that("summary.casecross() prints nothing and returns its values", {
  m <- casecross(
    cvd ~ o3mean,
    data = subset(CVDdaily, date <= as.Date("1987-12-31")),
    matchdow = TRUE,
    stratamonth = TRUE
  )
  expect_silent(s <- summary(m))
  expect_s3_class(s, "summary.casecross")
  expect_identical(s$n_cases, m$n_cases)
  expect_identical(s$ctable, coef(summary(m$cox_model)))
  expect_output(print(s), "Stratum length: calendar months")
  expect_output(print(s), "Matched on day of the week")
})

test_that("summary methods work when arguments are variables", {
  # The methods read these settings from the stored call.
  form <- cvd ~ 1
  sig_level <- 0.01
  as_text <- FALSE
  s <- summary(cosinor(
    form,
    date = "month",
    data = CVD,
    type = "monthly",
    alpha = sig_level,
    text = as_text
  ))
  expect_identical(s$alpha, 0.01)
  expect_type(s$phase, "double")
  expect_output(print(s), "significance level of 0.005")

  n_days <- 28
  confounder <- "tmpd"
  s <- summary(casecross(
    cvd ~ o3mean,
    data = subset(CVDdaily, date <= as.Date("1987-12-31")),
    stratalength = n_days,
    matchconf = confounder,
    confrange = 1
  ))
  expect_output(print(s), "Stratum length: 28 days")
  expect_output(print(s), "Matched on tmpd plus/minus 1")

  n_iter <- 60
  n_burnin <- 20
  m <- nscosinor(
    data = head(CVD, 60),
    response = "adj",
    cycles = 12,
    tau = c(10, 50),
    niters = n_iter,
    burnin = n_burnin
  )
  expect_identical(nrow(m$chains), 40L)
  expect_output(print(m), "Number of MCMC samples: 40")
  expect_output(print(summary(m)), "Number of MCMC samples: 40")
})

test_that("summary.monthglm() finds the family in the fitted model", {
  expected <- summary(monthglm(cvd ~ 1, data = CVD, family = poisson()))
  poisson_family <- poisson()
  for (family in list(poisson_family, "poisson", stats::poisson)) {
    s <- summary(monthglm(cvd ~ 1, data = CVD, family = family))
    expect_identical(s$month.effect, "RR")
    expect_equal(s$month.ests, expected$month.ests)
  }
})
