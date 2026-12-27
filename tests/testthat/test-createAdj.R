test_that("adjacency matrix works", {
  # Nearest neighbour matrix for 5 time points
  x <- c(NA, 1, NA, NA, NA)
  V <- toeplitz(x)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)

  # try out a few different patterns
  x <- c(1, 1, 1, NA, NA)
  V <- toeplitz(x)
  create_adj(V)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)

  x <- c(NA, NA, NA, NA, 1)
  V <- toeplitz(x)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)

  x <- c(NA, NA, NA, 1, 1)
  V <- toeplitz(x)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)

  x <- rep(1, 5)
  V <- toeplitz(x)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)

  x <- rep(NA, 5)
  V <- toeplitz(x)
  adj_mat <- create_adj(V)
  expect_snapshot(adj_mat)
})

test_that("adjacency matrix errors as expected", {
  # Nearest neighbour matrix for 5 time points
  x <- c(NA, 1, NA, NA, NA)
  V <- toeplitz(x)

  # fails when not a matrix
  expect_snapshot(
    error = TRUE,
    create_adj(matrix = as.data.frame(V))
  )
  # fails when not square
  expect_snapshot(
    error = TRUE,
    create_adj(matrix = rbind(V, c(rep(0, 5))))
  )
  # fails when not symmetric
  V[1, 2] <- 2
  expect_snapshot(
    error = TRUE,
    create_adj(matrix = V)
  )
})
