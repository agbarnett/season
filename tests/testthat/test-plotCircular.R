players <- data.frame(AFL[c("month", "players", "expected")])

test_that("plot_circular() gives the first colour to the first variable", {
  p <- plot_circular(
    players,
    time = "month",
    areas = c("players", "expected"),
    pieces.col = c("red", "blue")
  )
  dat <- ggplot2::layer_data(p)
  expect_equal(dat$y[dat$fill == "red"], players$players)
  expect_equal(dat$y[dat$fill == "blue"], players$expected)
})

test_that("plot_circular() turns the plot anti-clockwise with the same offset", {
  expect_no_message(
    p <- plot_circular(
      players,
      time = "month",
      areas = "players",
      clockwise = FALSE,
      legend = "none"
    )
  )
  expect_identical(p$coordinates$direction, -1)
  # January is centred at the top
  expect_equal(p$coordinates$start, -pi / 12)
  expect_identical(p$theme$legend.position, "none")
})

test_that("plot_circular() plots weekly data", {
  week <- data.frame(day = 1:7, counts = 7:1)
  p <- plot_circular(week, type = "weekly", time = "day", areas = "counts")
  scale <- ggplot2::get_panel_scales(p)$x
  expect_equal(scale$breaks, 0:6)
  expect_identical(scale$labels[1], "Mon")
  expect_equal(p$coordinates$start, -pi / 7)
  expect_equal(ggplot2::layer_data(p)$y, week$counts)
})

test_that("plot_circular() rejects other types of data", {
  expect_snapshot(
    error = TRUE,
    plot_circular(players, type = "daily", time = "month", areas = "players")
  )
})
