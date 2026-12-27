#' Print a summary of an [nscosinor()] object
#'
#' @inheritParams print.nsCosinor
#' @param x a `summary.nsCosinor` object produced by [summary.nsCosinor()].
#' @param digits number of significant digits.
#' @returns summary - Statistics for non-stationary cosinor based on MCMC
#'   chains.
#' @export
#' @examples
#' # model to fit an annual pattern to the monthly cardiovascular disease data
#' f <- c(12)
#' tau <- c(10,50)
#' # few iterations to keep the example fast, use several thousand in an analysis
#' res12 <- nscosinor(
#'   data = CVD,
#'   response = 'adj',
#'   cycles = f,
#'   niters = 60,
#'   burnin = 20,
#'   tau = tau
#' )
#' summary(res12)
print.summary.nsCosinor <- function(x, ...) {
#' }
#' }
print.summary.nsCosinor <- function(x, digits = 4, ...) {
  check_if_class(x, "summary.nsCosinor")
  labels <- paste0("cycle = ", format(x$cycles, trim = TRUE))
  sds <- rbind(x$stats$errorstats, x$stats$wstats)
  rownames(sds) <- c("Residual", paste0("Season (", labels, ")"))
  seasons <- rbind(x$stats$ampstats, x$stats$phasestats)
  rownames(seasons) <- c(
    paste0("Amplitude (", labels, ")"),
    paste0("Phase in radians (", labels, ")")
  )

  cli::cat_rule("Non-stationary cosinor")
  cat_field("Number of MCMC samples", x$niters - x$burnin)
  cli::cat_line("Mean and 95% confidence interval from the MCMC chains")
  cli::cat_line()
  cli::cat_rule("Standard deviations")
  print_estimates(sds, digits = digits, ...)
  cli::cat_line()
  cli::cat_rule("Amplitude and phase")
  print_estimates(seasons, digits = digits, ...)
  invisible(x)
}
