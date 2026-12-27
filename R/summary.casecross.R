## Oct 2011
#' Summary of the Results of a Case-crossover Model
#'
#' The default summary method for an object produced by [casecross()]. Shows the
#' number of control days, the average number of control days per case days, and
#' the parameter estimates.
#'
#' @param object a [casecross()] object produced by [casecross()].
#' @inheritParams print.nsCosinor
#' @returns The number of control days, the average number of control days per
#'   case days, and the parameter estimates.
#' @param x a `summary.casecross` object produced by [summary.casecross()].
#' @param \dots further arguments passed to or from other methods.
#' @returns `summary.casecross()` returns a list with the following elements:
#'   * `stratalength`: length of the strata in days.
#'   * `stratamonth`: strata are calendar months (TRUE/FALSE).
#'   * `matchdow`: matched on day of the week (TRUE/FALSE).
#'   * `matchconf`: name of the matched confounder, or `NULL`.
#'   * `confrange`: range of the confounder within which case and control days
#'     are matched.
#'   * `n_cases`: total number of cases.
#'   * `n_case_days`: number of case days with available control days.
#'   * `n_control_days`: average number of control days per case day.
#'   * `ctable`: table of regression coefficients.
#'
#'   `print.summary.casecross()` returns `x` invisibly.
#' @author Adrian Barnett \email{a.barnett@qut.edu.au}
#' @seealso [casecross()]
#' @examples
#' \donttest{
#' # cardiovascular disease data
#' # subset for example
#' CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
#' # Effect of ozone on CVD death
#' model1 <- casecross(
#'   cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
#'   data = CVDdaily
#' )
#' summary(model1)
#' # match on day of the week
#' model2 <- casecross(cvd ~ o3mean + tmpd, matchdow = TRUE, data = CVDdaily)
#' summary(model2)
#' # match on temperature to within a degree
#' model3 <- casecross(
#'   cvd ~ o3mean + Mon + Tue + Wed + Thu + Fri + Sat,
#'   data = CVDdaily,
#'   matchconf = 'tmpd',
#'   confrange = 1
#' )
#' summary(model3)
#' }
#' @export
summary.casecross <- function(object, ...) {
  check_if_casecross(object)
  result <- list(
    stratalength = object$call$stratalength,
    stratamonth = object$call$stratamonth,
    matchdow = object$call$matchdow,
    matchconf = object$call$matchconf,
    confrange = object$call$confrange,
    n_cases = object$n_cases,
    n_case_days = object$n_case_days,
    n_control_days = object$n_control_days,
    ctable = stats::coef(summary(object$cox_model))
  )
  class(result) <- c("summary.casecross", class(result))
  # uses print.summary.casecross
  result
}

#' @rdname summary.casecross
#' @export
print.summary.casecross <- function(x, ...) {
  check_if_class(x, "summary.casecross")
  strata <- if (x$stratamonth) {
    "calendar months"
  } else {
    paste(x$stratalength, "days")
  }
  cli::cat_rule("Time-stratified case-crossover")
  cat_field("Stratum length", strata)
  if (x$matchdow) {
    cli::cat_line("Matched on day of the week")
  }
  if (!is.null(x$matchconf)) {
    cli::cat_line("Matched on ", x$matchconf, " plus/minus ", x$confrange)
  }
  cat_field("Total number of cases", x$n_cases)
  cat_field("Number of case days with available control days", x$n_case_days)
  cat_field("Average number of control days per case day", x$n_control_days)
  cli::cat_line()
  cli::cat_rule("Parameter estimates")
  stats::printCoefmat(x$ctable, has.Pvalue = TRUE, ...)
  invisible(x)
}
