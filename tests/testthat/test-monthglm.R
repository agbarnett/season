test_that("monthglm returns a monthglm object whose coefficients are stable", {
  m <- monthglm(
    cvd ~ 1,
    data = CVD,
    family = poisson(),
    offsetpop = expression(pop / 100000),
    offsetmonth = TRUE
  )
  expect_s3_class(m, "monthglm")
  expect_named(m, c("call", "glm", "fitted.values", "residuals"))
  expect_snapshot(coef(m$glm))
})

test_that("monthglm labels months correctly if a month is absent", {
  no_june <- subset(CVD, month != 6)
  no_june$name <- month.name[no_june$month]
  reference <- glm(cvd ~ factor(month), data = no_june, family = poisson())
  expected <- setNames(
    coef(reference),
    c("(Intercept)", paste0("months", month.abb[c(2:5, 7:12)]))
  )
  for (monthvar in c("month", "name")) {
    m <- monthglm(
      cvd ~ 1,
      data = no_june,
      family = poisson(),
      monthvar = monthvar
    )
    expect_equal(coef(m$glm), expected)
  }
})

test_that("monthglm matches the levels of a month factor by name", {
  expected <- monthglm(cvd ~ 1, CVD, family = poisson(), offsetmonth = TRUE)
  # factor() sorts the levels alphabetically
  CVD$month <- factor(month.abb[CVD$month])
  m <- monthglm(cvd ~ 1, CVD, family = poisson(), offsetmonth = TRUE)
  expect_equal(coef(m$glm), coef(expected$glm))
})

test_that("monthglm rejects refmonth outside 1:12", {
  expect_snapshot(
    error = TRUE,
    monthglm(cvd ~ 1, data = CVD, family = poisson(), refmonth = 0)
  )
  expect_snapshot(
    error = TRUE,
    monthglm(cvd ~ 1, data = CVD, family = poisson(), refmonth = 13)
  )
})

test_that("monthglm fails when invalid family used", {
  expect_snapshot(
    error = TRUE,
    monthglm(cvd ~ 1, data = CVD, family = fish(), refmonth = 1)
  )
})

test_that("monthglm fails when invalid monthvariable used", {
  expect_snapshot(
    error = TRUE,
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      monthvar = "year"
    )
  )
})

test_that("monthglm offsets work and fail appropriately", {
  expect_silent(
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetpop = expression(pop / 1000)
    )
  )
  expect_snapshot(
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetpop = expression(pop)
    )
  )
  expect_snapshot(
    error = TRUE,
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetpop = expression(bananas)
    )
  )
  expect_silent(
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetmonth = TRUE
    )
  )
  expect_silent(
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetmonth = FALSE
    )
  )
  expect_snapshot(
    error = TRUE,
    monthglm(
      cvd ~ 1,
      data = CVD,
      family = poisson(),
      refmonth = 1,
      offsetmonth = "January"
    )
  )
})

test_that("monthglm omits the reference month from the coefficients", {
  # 12 months − 1 reference = 11 month terms, plus the intercept.
  m_jan <- monthglm(cvd ~ 1, data = CVD, family = poisson(), refmonth = 1)
  m_jul <- monthglm(cvd ~ 1, data = CVD, family = poisson(), refmonth = 7)

  expect_length(grep("^months", names(coef(m_jan$glm))), 11)
  expect_false("monthsJan" %in% names(coef(m_jan$glm)))
  expect_false("monthsJul" %in% names(coef(m_jul$glm)))
})

test_that("monthglm() offsetmonth does not depend on the row order", {
  dat <- CVD[order(CVD$month), ]
  fit <- monthglm(cvd ~ 1, data = dat, family = poisson(), offsetmonth = TRUE)
  dat$days <- as.numeric(format(
    as.Date(sprintf(
      "%d-%02d-01",
      dat$year + dat$month %/% 12,
      dat$month %% 12 + 1
    )) -
      1,
    "%d"
  ))
  expected <- glm(
    cvd ~ factor(month),
    data = dat,
    family = poisson(),
    offset = log(days / (365.25 / 12))
  )
  expect_equal(unname(coef(fit$glm)), unname(coef(expected)))
})

test_that("monthglm() accepts factors without month names", {
  dat <- CVD
  dat$month <- factor(dat$month, labels = letters[1:12])
  fit <- function(d) coef(monthglm(cvd ~ 1, data = d, family = poisson())$glm)
  expect_equal(fit(dat), fit(CVD))
})
