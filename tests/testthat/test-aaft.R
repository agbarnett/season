cvd_test <- head(CVD$cvd, 50)
surr_1 <- aaft(data = cvd_test, nsur = 1)
surr_5 <- aaft(data = cvd_test, nsur = 5)
# plot(cvd_test, type = 'l')
# lines(surr_1[, 1], col = 'red')

test_that("aaft returns correct dimension", {
  expect_identical(dim(surr_1), c(50L, 1L))
  expect_identical(dim(surr_5), c(50L, 5L))
})

test_that("aaft returns a different set of numbers to input", {
  expect_false(identical(cvd_test, as.numeric(surr_1)))
  expect_false(identical(cvd_test, as.numeric(surr_5[, 1])))
  expect_false(identical(cvd_test, as.numeric(surr_5[, 2])))
  expect_false(identical(cvd_test, as.numeric(surr_5[, 3])))
  expect_false(identical(cvd_test, as.numeric(surr_5[, 4])))
  expect_false(identical(cvd_test, as.numeric(surr_5[, 5])))
})

test_that("aaft returns same second order characteristics", {
  expect_equal(var(cvd_test), var(surr_1), ignore_attr = TRUE)
  expect_equal(mean(cvd_test), mean(surr_1), ignore_attr = TRUE)
  expect_equal(sd(cvd_test), sd(surr_1), ignore_attr = TRUE)

  expect_all_equal(
    object = apply(surr_5, MARGIN = 2, FUN = var),
    expected = var(cvd_test)
  )

  expect_all_equal(
    object = colMeans(surr_5),
    expected = mean(cvd_test)
  )

  expect_all_equal(
    object = apply(surr_5, MARGIN = 2, FUN = sd),
    expected = sd(cvd_test)
  )
})

test_that("aaft() accepts series with an odd length", {
  set.seed(2026 - 12 - 26)
  # autoregressive series with a lag-one autocorrelation near 0.8
  x <- as.numeric(stats::arima.sim(list(ar = 0.8), n = 501))
  surr <- aaft(x, nsur = 20)
  expect_identical(dim(surr), c(501L, 20L))
  expect_equal(apply(surr, 2, sort), matrix(sort(x), 501, 20))

  lag_one <- function(x) stats::cor(x[-1], x[-length(x)])
  expect_equal(mean(apply(surr, 2, lag_one)), lag_one(x), tolerance = 0.05)
  # and so does the test that uses the surrogates
  expect_s3_class(nonlintest(x[1:101], n.lag = 2, n.boot = 10), "nonlintest")
})
