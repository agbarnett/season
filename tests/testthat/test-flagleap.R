cvd_flag_leap <- flagleap(CVD, report = FALSE)

test_that("flagleap works", {
  expect_identical(cvd_flag_leap$n_days_month[2], 28) # Feb
  expect_identical(cvd_flag_leap$n_days_month[158], 29) # leap Feb
  expect_identical(cvd_flag_leap$month[2], 2)
  expect_identical(cvd_flag_leap$month[158], 2)
  expect_identical(cvd_flag_leap$year[2], 1987)
  expect_identical(cvd_flag_leap$year[158], 2000)

  expect_snapshot(
    flagleap(CVD, report = TRUE)
  )
})
# that flagleap can distinguish leap months from regular months (Feb),
## and correctly identify year and month.

test_that("flagleap() does not depend on the time zone", {
  expected <- flagleap(CVD, report = FALSE)
  for (tz in c("Pacific/Auckland", "Pacific/Honolulu")) {
    withr::with_timezone(
      tz,
      expect_identical(flagleap(CVD, report = FALSE), expected)
    )
  }
})

test_that("flagleap() matches the months to the rows of the data", {
  dat <- data.frame(year = c(2000, 1999), month = c(2, 2))
  expect_message(
    expect_message(days <- flagleap(dat, matchin = TRUE), "days: 731"),
    "index times: 2"
  )
  expect_identical(days$n_days_month, c(29, 28))
})
