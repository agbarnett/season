test_that("inyrfraction fails type is not one of defined set", {
  expect_snapshot(
    error = TRUE,
    invyrfraction(frac = c(0, 0.5, 1), type = "minutes", text = TRUE)
  )
})

test_that("inyrfraction works", {
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "hourly", text = TRUE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "hourly", text = FALSE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 0.99), type = "daily", text = TRUE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 0.99), type = "daily", text = FALSE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "weekly", text = TRUE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "weekly", text = FALSE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "monthly", text = TRUE)
  )
  expect_snapshot(
    invyrfraction(frac = c(0, 0.5, 1), type = "monthly", text = FALSE)
  )
})

## Uses easily visually identifiable year fractions to test
## if the function correctly maps them to their month/hour/week

test_that("invyrfraction_chr() and invyrfraction_num() set the text argument", {
  frac <- c(0, 0.5, 0.99)
  for (type in c("daily", "weekly", "monthly", "hourly")) {
    expect_identical(
      invyrfraction_chr(frac, type = type),
      invyrfraction(frac, type = type, text = TRUE)
    )
    expect_identical(
      invyrfraction_num(frac, type = type),
      invyrfraction(frac, type = type, text = FALSE)
    )
  }
})

test_that("invyrfraction() rejects fractions outside 0 to 1", {
  expect_snapshot(error = TRUE, invyrfraction(c(0.5, 1.2)))
})
