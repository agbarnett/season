c <- matrix(0, 5, 5)
c[1, ] <- c(45, 26, 12.8, 4.8, 1)
c[2, ] <- c(26, 34, 18, 7.6, 2)
c[3, ] <- c(12.8, 18, 23.2, 10.4, 3)
c[4, ] <- c(4.8, 7.6, 10.4, 13.2, 4)
c[5, ] <- c(1, 2, 3, 4, 5)

test_that("Moment estimation matrix warns appropriately", {
  expect_snapshot(
    third(1:5, n.lag = 5, centre = FALSE)
  )
})

test_that("Moment estimation matrix is correct", {
  # suppress warning added to check calculuation - we specifically
  # capture the moment estimation warning above
  d <- suppressWarnings(third(1:5, n.lag = 5, centre = FALSE))
  expect_identical(d$third[6:10, 6:10], c)
})

test_that("third() sums the products over the observed series only", {
  x <- c(3, -1, 4, 1, -5, 9, 2, -6, 5, 3, -5, 8)
  n <- length(x)
  n_lag <- 4
  res <- third(x, n.lag = n_lag, centre = FALSE, outmax = FALSE)$third
  for (j in 0:n_lag) {
    for (k in j:n_lag) {
      t <- seq_len(n - k)
      expected <- sum(x[t] * x[t + j] * x[t + k]) / n
      expect_equal(res[n_lag + 1 + j, n_lag + 1 + k], expected)
      expect_equal(res[n_lag + 1 - k, n_lag + 1 + j - k], expected)
    }
  }
})

test_that("structure is correct", {
  # suppress warning added to check calculuation - we specifically
  # capture the moment estimation warning above
  d <- suppressWarnings(third(1:5, n.lag = 5, centre = FALSE))
  expect_snapshot(d$waxis)
  expect_snapshot(d$third)
})

## test if third works for a simple vector for numbers 1-5,
## expected matrix assembled within test but constructed elsewhere due
## to lengthy code
