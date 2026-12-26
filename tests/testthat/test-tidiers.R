test_that("tidy.casecross() passes its arguments to broom", {
  m <- casecross(
    cvd ~ o3mean + tmpd,
    data = subset(CVDdaily, date <= as.Date("1987-12-31"))
  )
  est <- tidy(m)
  expect_named(est, c("term", "estimate", "std.error", "statistic", "p.value"))
  expect_equal(est$estimate, unname(coef(m$cox_model)))

  ci <- tidy(m, exponentiate = TRUE, conf.int = TRUE, conf.level = 0.9)
  expect_equal(ci$estimate, exp(est$estimate))
  z <- stats::qnorm(0.95)
  expect_equal(ci$conf.low, exp(est$estimate - z * est$std.error))
  expect_equal(ci$conf.high, exp(est$estimate + z * est$std.error))

  expect_identical(nrow(glance(m)), 1L)
  expect_true(all(c(".fitted", ".resid") %in% names(augment(m))))
})

test_that("Cosinor and monthglm tidiers match those of the glm", {
  models <- list(
    cosinor(
      cvd ~ 1,
      date = "month",
      data = CVD,
      type = "monthly",
      family = poisson()
    ),
    monthglm(cvd ~ 1, data = CVD, family = poisson())
  )
  for (m in models) {
    expect_equal(tidy(m), broom::tidy(m$glm))
    expect_equal(
      tidy(m, exponentiate = TRUE)$estimate,
      unname(exp(coef(m$glm)))
    )
    expect_equal(glance(m), broom::glance(m$glm))
    expect_equal(augment(m), broom::augment(m$glm))
    expect_equal(
      augment(m, type.predict = "response")$.fitted,
      unname(stats::fitted(m$glm))
    )
  }
})

test_that("nsCosinor tidiers match the summary and the fitted values", {
  set.seed(2026 - 12 - 26)
  dat <- head(CVD, 60)
  m <- nscosinor(
    data = dat,
    response = "adj",
    cycles = c(6, 12),
    tau = c(10, 50, 50),
    niters = 80,
    burnin = 20,
    div = 1000
  )
  s <- summary(m)$stats

  est <- tidy(m)
  expect_identical(est$term, colnames(m$chains))
  expected <- rbind(s$errorstats, s$wstats, s$phasestats, s$ampstats)
  expect_equal(as.matrix(est[, -1]), expected, ignore_attr = TRUE)
  narrow <- tidy(m, conf.level = 0.5)
  expect_true(all(narrow$upper - narrow$lower < est$upper - est$lower))

  one_row <- glance(m)
  expect_identical(nrow(one_row), 1L)
  expect_identical(one_row$nobs, 60L)
  expect_identical(one_row$n.cycles, 2L)
  expect_identical(one_row$n.samples, 60L)
  expect_equal(one_row$sigma, s$errorstats[["mean"]])
  expect_gt(one_row$min.ess, 0)

  obs <- augment(m)
  expect_identical(obs$time, m$time)
  expect_identical(obs$.fitted, m$fitted.values$mean)
  expect_equal(obs$.trend + obs$.season + obs$.resid, dat$adj)
  with_data <- augment(m, data = dat)
  expect_identical(with_data$adj, dat$adj)
  expect_identical(with_data[names(obs)[-1]], obs[-1])
  expect_snapshot(augment(m, data = CVD), error = TRUE)
})

test_that("tidy.nsCosinor() treats the phase as circular", {
  # samples on both sides of zero
  samples <- c(rep(0.1, 50), rep(2 * pi - 0.1, 50))
  chains <- coda::mcmc(cbind(
    std.error = 1,
    std.season1 = 1,
    phase1 = samples,
    amplitude1 = 1
  ))
  m <- structure(list(chains = chains), class = "nsCosinor")
  phase <- tidy(m)[3, ]
  expect_equal(phase$mean, 0, tolerance = 1e-8)
  expect_equal(c(phase$lower, phase$upper), c(-0.1, 0.1))
})

test_that("nonlintest tidiers return the test statistics", {
  set.seed(2026 - 12 - 26)
  res <- nonlintest(stats::rnorm(80), n.lag = 3, n.boot = 10)
  est <- tidy(res)
  expect_identical(nrow(est), 1L)
  expect_identical(est$statistic, res$stats$outside)
  expect_identical(est$p.value, res$stats$pvalue)
  expect_identical(glance(res), est)
})
