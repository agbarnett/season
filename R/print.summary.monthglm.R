#' Printing a summary of a month.glm
#'
#' @param x a `summary.monthglm` object produced by [summary.monthglm()].
#' @param \dots further arguments passed to or from other methods.
#' @returns summary of monthglm results. This includes, number of observations,
#'  and a table of the mean, lower, upper, z value, and p value for each of the
#'  months.
#' @examples
#' mmodel <- monthglm(
#'   formula = cvd~1,
#'   data = CVD,
#'   family = poisson(),
#'   offsetpop = expression(pop/100000),
#'   offsetmonth = TRUE
#'   )
#' summary(mmodel)
#' @export
print.summary.monthglm <- function(x, ...) {
  heading <- switch(
    x$month.effect,
    RR = "Rate ratios",
    OR = "Odds ratios",
    "Differences"
  )
  cat_field("Number of observations", x$n)
  cli::cat_line()
  cli::cat_rule(paste(heading, "by month"))
  print(x$month.ests, ...)
  invisible(x)
}
