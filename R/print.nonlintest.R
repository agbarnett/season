#' Print the Results of the Non-linear Test
#'
#' The default print method for a `nonlintest` object produced by
#' [nonlintest()].
#'
#' @param x a `nonlintest` object produced by [nonlintest()].
#' @param \dots additional arguments to [plot()]
#' @returns summary of Results of the Non-linear Test.
#' @author Adrian Barnett \email{a.barnett@qut.edu.au}
#' @seealso [nonlintest()] [plot.nonlintest()]
#' @export
#' @examples
#' \donttest{
#' \dontrun{
#' test_res <- nonlintest(data = CVD$cvd, n.lag = 4, n.boot = 1000)
#' test_res
#' }
#' }
print.nonlintest <- function(x, ...) {
  check_if_nonlintest(x)
  region <- x$region
  lags <- function(value) {
    index <- which(region == value, arr.ind = TRUE) - 1
    paste0("(", index[, 1], ", ", index[, 2], ")", collapse = " ")
  }

  cli::cat_rule("Third-order moment outside the test limits")
  if (max(region) > 0) {
    cat_field("Largest positive difference", format(max(region), ...))
    cat_field("  at lags", lags(max(region)))
  } else {
    cli::cat_line("Largest difference is zero")
  }
  if (min(region) < 0) {
    cat_field("Largest negative difference", format(min(region), ...))
    cat_field("  at lags", lags(min(region)))
  } else {
    cli::cat_line("Smallest difference is zero")
  }

  cli::cat_line()
  cli::cat_rule("Bootstrap test of non-linearity")
  cli::cat_line("Total area outside the test limits:")
  print(
    data.frame(
      observed = x$stats$outside,
      "obs/SD" = x$stats$stan,
      "median-null" = x$stats$median,
      "95%-null" = x$stats$upper,
      "p-value" = x$stats$pvalue,
      check.names = FALSE
    ),
    row.names = FALSE,
    ...
  )
  invisible(x)
}
