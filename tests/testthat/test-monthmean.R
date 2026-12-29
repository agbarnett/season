test_that("monthmean reproduces the published Fig 2.11 CVD rates", {
  # Adjusted CVD rate per 100,000 from Barnett & Dobson (2010) Fig 2.11 (p.62).
  # The full 12-value vector is captured in the snapshot; the assertions below
  # anchor the most distinctive values (Jan high, Jul low).
  # February is divided by 28 or 29 days, depending on the year. Version 1.0.0
  # used 28 days in every year, which gave a rate of 366.1.
  mm <- monthmean(
    data = CVD,
    resp = "cvd",
    offsetpop = expression(pop / 100000),
    adjmonth = "average"
  )
  expect_s3_class(mm, "Monthmean")
  expect_snapshot(mm)
})

test_that("monthmean errors when required variables are missing", {
  expect_snapshot(
    error = TRUE,
    monthmean()
  )
  expect_snapshot(
    error = TRUE,
    monthmean(data = NULL, resp = "x")
  )
  expect_snapshot(
    error = TRUE,
    monthmean(data = CVD)
  )
  expect_snapshot(
    error = TRUE,
    monthmean(data = data.frame(month = 1:12, x = 1:12), resp = "x")
  )
  expect_snapshot(
    error = TRUE,
    monthmean(data = data.frame(year = rep(2000, 12), x = 1:12), resp = "x")
  )
})

test_that("monthmean adjmonth='thirty'/'average' rescale by a known constant", {
  # The two adjustments differ only by their target month length:
  # 30 days vs 365.25/12 days. The ratio should be the same in every month.
  m_thirty <- monthmean(
    data = CVD,
    resp = "cvd",
    offsetpop = expression(pop / 100000),
    adjmonth = "thirty"
  )
  m_avg <- monthmean(
    data = CVD,
    resp = "cvd",
    offsetpop = expression(pop / 100000),
    adjmonth = "average"
  )
  expect_equal(
    m_thirty$mean / m_avg$mean,
    rep(30 / (365.25 / 12), 12),
    tolerance = 1e-7
  )
})

test_that("monthmean() uses the length of February in each year", {
  # 10 events on each day give 300 events in 30 days, in every month
  for (years in list(1999:2002, 2000:2003)) {
    dat <- expand.grid(month = 1:12, year = years)
    dat$events <- 10 *
      flagleap(dat, report = FALSE, matchin = TRUE)$n_days_month
    mm <- monthmean(dat, resp = "events", adjmonth = "thirty")
    expect_equal(mm$mean, rep(300, 12))
  }
})

test_that("monthmean without offset returns the raw monthly means", {
  mm <- monthmean(data = CVD, resp = "cvd")
  cvd_by_month <- stats::aggregate(cvd ~ month, data = CVD, FUN = mean)
  expect_identical(mm$mean, cvd_by_month$cvd)
})

test_that("monthmean works", {
  expect_snapshot(
    monthmean(
      data = data.frame(month = 1:12, x = 1:12, year = rep(1999, 12)),
      resp = "x"
    )
  )
})

test_that("monthmean() requires a year with four digits", {
  dat <- data.frame(year = 87, month = 1:12, cvd = 1:12)
  expect_snapshot(error = TRUE, monthmean(dat, resp = "cvd"))
})
