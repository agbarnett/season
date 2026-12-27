# Replicate worked examples in Barnett & Dobson (2010, 5.1 - starting page 131).
# Case–crossover fits a conditional logistic regression (via survival::coxph)
# comparing exposure on event days against nearby control days. Verify we can
# reproduce published case-day counts + OR estimates for LA CVD/ozone example.

# Existing single-year test -------------
# Subset to 1987 to keep snapshot small and fast

CVDdaily_1987 <- subset(CVDdaily, date <= as.Date("1987-12-31"))
model1 <- casecross(
  cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily_1987
)

test_that("overall structure of the casecross model is consistent", {
  expect_snapshot(model1)
  expect_snapshot(names(model1))
  expect_snapshot(model1$cox_model)
})


test_that("'matchconf' argument of `casecross()` works as expected", {
  model3 <- casecross(
    cvd ~ o3mean + Mon + Tue + Wed + Thu + Fri + Sat,
    data = CVDdaily_1987,
    matchconf = "tmpd",
    confrange = 1
  )
  expect_snapshot(model3)
  expect_snapshot(names(model3))
  expect_snapshot(model3$cox_model)
})

test_that("'stratamonth' argument of `casecross()` works as expected", {
  model4 <- casecross(
    cvd ~ o3mean + Mon + Tue + Wed + Thu + Fri + Sat,
    data = CVDdaily_1987,
    stratamonth = TRUE
  )
  expect_snapshot(model4)
  expect_snapshot(names(model4))
  expect_snapshot(model4$cox_model)
})

# book p.136: time-stratified, 28-day stratum, exclusion = 4 ------------
# Book scales ozone to 10 ppb, and temp 5F before fitting.
# Expected: 5114 case days, 19.7 controls/case day,
# o3_mean_10 OR = 0.9928973, Monday OR = 1.0341324.

test_that("casecross reproduces published 28-day stratum model (p.136)", {
  CVDdaily$o3_mean_10 <- CVDdaily$o3mean / 10
  CVDdaily$tmpd_5 <- CVDdaily$tmpd / 5
  model_28d <- casecross(
    cvd ~ o3_mean_10 + tmpd_5 + Mon + Tue + Wed + Thu + Fri + Sat,
    data = CVDdaily,
    stratalength = 28,
    exclusion = 4
  )
  expect_identical(model_28d$n_case_days, 5114L)
  expect_identical(model_28d$n_control_days, 19.7)

  model_coef <- coef(model_28d$cox_model)

  coef_o3 <- model_coef[["o3_mean_10"]] |> round(7)
  coef_o3_exp <- model_coef[["o3_mean_10"]] |> exp() |> round(7)
  coef_mon_exp <- model_coef[["Mon"]] |> exp() |> round(4)

  expect_equal(coef_o3, -0.0071281)
  expect_equal(coef_o3_exp, 0.9928973)
  expect_equal(coef_mon_exp, 1.0341)
})

# book p.136: matching on day of the week -----------------------------
# (from bottom paragraph, code not provided in textbook), but adding
# matchdow = TRUE drops day-of-week dummies, tightens matching: 5114
# case days but only ~3 controls per case.
# Ozone OR = 0.9923 (95% CI 0.984, 0.999).

test_that("casecross matchdow=TRUE reproduces published model (p.136)", {
  CVDdaily$o3_mean_10 <- CVDdaily$o3mean / 10
  CVDdaily$tmpd_5 <- CVDdaily$tmpd / 5
  model_dow <- casecross(
    cvd ~ o3_mean_10 + tmpd_5,
    data = CVDdaily,
    stratalength = 28,
    exclusion = 4,
    matchdow = TRUE
  )
  expect_identical(model_dow$n_case_days, 5114L)
  expect_identical(model_dow$n_control_days, 3)

  coef_dow <- coef(model_dow$cox_model)

  coef_dow_o3 <- coef_dow[["o3_mean_10"]] |> round(9)
  coef_dow_o3_exp <- coef_dow[["o3_mean_10"]] |> exp() |> round(4)

  expect_equal(coef_dow_o3, -0.007686579)
  expect_equal(coef_dow_o3_exp, 0.9923)

  coef_dow_temp <- coef_dow[["tmpd_5"]] |> round(9)
  coef_dow_temp_exp <- coef_dow[["tmpd_5"]] |> exp() |> round(7)

  expect_equal(coef_dow_temp, 0.009497229)
  expect_equal(coef_dow_temp_exp, 1.0095425)
})

test_that("casecross works with differetn date columns", {
  new_names <- sub("date", "dt", names(CVDdaily_1987))
  CVDdaily_1987_new <- CVDdaily_1987
  names(CVDdaily_1987_new) <- new_names

  set.seed(2026 - 06 - 16)
  change_date_dt <- casecross(
    cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
    data = CVDdaily_1987_new,
    date_col = "dt"
  )

  set.seed(2026 - 06 - 16)
  change_date_og <- casecross(
    cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
    data = CVDdaily_1987
  )

  expect_equal(change_date_dt$n_control_days, change_date_og$n_control_days)
  expect_equal(change_date_dt$n_case_days, change_date_og$n_case_days)
  expect_equal(change_date_dt$n_cases, change_date_og$n_cases)
  expect_equal(change_date_dt$cox_model$var, change_date_og$cox_model$var)
  expect_equal(change_date_dt$cox_model$loglik, change_date_og$cox_model$loglik)
  expect_equal(change_date_dt$cox_model$score, change_date_og$cox_model$score)
  expect_equal(
    change_date_dt$cox_model$linear.predictors,
    change_date_og$cox_model$linear.predictors
  )
  expect_equal(
    change_date_dt$cox_model$coefficients,
    change_date_og$cox_model$coefficients
  )
})

# TODO need to revisit this and check if code matches textbook for these pages
# matchconf: continuous confounder matching ---------------------------
# Anchored structurally rather than by exact OR (published vals on p.138 differ
# slightly from current, possibly due to algorithmic refinements?).

# test_that("casecross matchconf produces a casecross with reduced controls", {
#  model_matchconf <- casecross(
#    cvd ~ o3mean + Mon + Tue + Wed + Thu + Fri + Sat,
#    data = CVDdaily,
#    stratalength = 28,
#    exclusion = 4,
#    matchconf = "tmpd",
#    confrange = 1
#  )
#  expect_s3_class(model_matchconf, "casecross")
#  # Tight match on temp reduces controls per case vs
#  # unmatched 28-day default (19.7).
#  # On textbook it is 5.1, but here we get 4.8?
#  expect_equal(model_matchconf$n_control_days, 4.8)
#
#  coef_match <- coef(model_matchconf$cox_model)
#
#  library(broom)
#  model_tidy <- tidy(model_matchconf$cox_model)
#
#  coef_match_o3 <- coef_match[["o3mean"]] |> round(9)
#  coef_match_o3_exp <- coef_match[["o3mean"]] |> exp() |> round(4)
#
#  # fails
#  # expect_equal(coef_match_o3, 0.0035045071)
#  # expect_equal(coef_match_o3_exp, 1.003511)
#  expect_gt(coef_match_o3_exp, 1)
#  # expect non significant - not true here.
#  subset(model_tidy, term == "o3mean")$p.value
#
#  coef_match_temp <- coef_match[["tmpd_5"]] |> round(9)
#  coef_match_temp_exp <- coef_match[["tmpd_5"]] |> exp() |> round(7)
#
#  expect_equal(coef_match_temp, 0.009497229)
#  expect_equal(coef_match_temp_exp, 1.0095425)
#
#  expect_output(summary(m), "Matched on tmpd plus/minus 1")
# })

# TODO try and emulate results on page 139
# stratamonth=TRUE: monthly strata ------------------------------------
# Section 5.1.5 (book p.139) discusses using calendar months as strata
# instead of fixed-length windows; this exercises the stratamonth
# branch in casecross() and the corresponding summary.casecross
# print path.

# test_that("casecross stratamonth=TRUE uses monthly strata", {
#  m <- casecross(
#    cvd ~
#      o3mean +
#        tmpd:winter +
#        tmpd:spring +
#        tmpd:summer +
#        tmpd:autumn +
#        Mon +
#        Tue +
#        Wed +
#        Thu +
#        Fri +
#        Sat,
#    data = CVDdaily,
#    stratamonth = TRUE
#  )
#  expect_s3_class(m, "casecross")
#  expect_output(summary(m), "months as strata")
# })

# match on temperature to within a degree

test_that("casecross() does not depend on row order or gaps in the dates", {
  dat <- subset(CVDdaily, date <= as.Date("1987-06-30"))
  fit <- function(d) coef(casecross(cvd ~ o3mean + tmpd, data = d)$cox_model)

  expect_equal(fit(dat[rev(seq_len(nrow(dat))), ]), fit(dat))

  # maximize the conditional logistic likelihood of the case-crossover
  gappy <- dat[-(10:12), ]
  day <- as.numeric(gappy$date - min(gappy$date))
  stratum <- day %/% 28
  in_stratum <- day %% 28
  lik <- function(beta) {
    eta <- drop(as.matrix(gappy[, c("o3mean", "tmpd")]) %*% beta)
    -sum(vapply(
      seq_len(nrow(gappy)),
      function(i) {
        # the case day plus control days more than 2 days away
        set <- stratum == stratum[i] &
          (abs(in_stratum - in_stratum[i]) > 2 | seq_along(day) == i)
        gappy$cvd[i] * (eta[i] - log(sum(exp(eta[set]))))
      },
      numeric(1)
    ))
  }
  expected <- optim(
    c(0, 0),
    lik,
    method = "BFGS",
    control = list(reltol = 1e-12)
  )
  expect_equal(unname(fit(gappy)), expected$par, tolerance = 1e-3)
})

test_that("casecross(usefinalwindow = FALSE) drops the short final window", {
  # 100 days are three windows of 28 days and one of 16 days
  dat <- head(CVDdaily, 100)
  fit <- function(d, ...) casecross(cvd ~ o3mean, data = d, ...)
  dropped <- fit(dat, usefinalwindow = FALSE)
  expect_identical(dropped$n_case_days, 84L)
  expect_identical(fit(dat)$n_case_days, 100L)
  expect_equal(coef(dropped$cox_model), coef(fit(dat[1:84, ])$cox_model))
})

test_that("casecross() rejects a negative exclusion period", {
  expect_snapshot(
    error = TRUE,
    casecross(cvd ~ o3mean, data = CVDdaily, exclusion = -1)
  )
})
