## print.nsCosinor.R
## Prints basic results from nsCosinor

#' Print the Results of a Non-stationary Cosinor
#'
#' The default print method for a `nsCosinor` object produced by
#' [nscosinor()].
#'
#' Prints out the model call, number of MCMC samples, sample size and residual
#' summary statistics.
#'
#' @param x a `nsCosinor` object produced by [nscosinor()].
#' @param \dots further arguments passed to or from other methods.
#' @returns Prints out the model call, number of MCMC samples, sample size and
#'   residual summary statistics.
#' @author Adrian Barnett \email{a.barnett@qut.edu.au}
#' @seealso [nscosinor()] [summary.nsCosinor()]
#' @examples
#' # model to fit an annual pattern to the monthly cardiovascular disease data
#' f <- 12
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
#' res12
#' summary(res12)
#' @export
print.nsCosinor <- function(x, ...) {
  check_if_nscosinor(x)
  cli::cat_rule("Non-stationary cosinor")
  cli::cat_line("Call:")
  print(x$call)
  cli::cat_line()
  cat_field("Number of MCMC samples", nrow(x$chains))
  cat_field("Length of time series", x$n)
  cli::cat_line()
  cli::cat_rule("Residuals")
  print(summary(x$residuals), ...)
  invisible(x)
}
