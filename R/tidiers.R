#' @importFrom generics tidy glance augment
#' @export
generics::tidy

#' @export
generics::glance

#' @export
generics::augment

#' Tidy a casecross object
#'
#' This implements the tidy method for [broom::tidy.coxph()].
#'
#' @param x A `casecross` object returned from [survival::coxph()].
#'
#' @param exponentiate Logical indicating whether or not to exponentiate the
#'   coefficient estimates. This is typical for logistic and multinomial
#'   regressions, but a bad idea if there is no log or logit link. Defaults to
#'   FALSE.
#' @param conf.int Logical indicating whether or not to include a confidence
#'   interval in the tidied output. Defaults to FALSE.
#' @param conf.level The confidence level to use for the confidence interval
#'   if conf.int = TRUE. Must be strictly greater than 0 and less than 1.
#'   Defaults to 0.95, which corresponds to a 95 percent confidence interval.
#' @param ...	For `tidy()`, additional arguments passed to `summary(x, ...)`.
#'   Otherwise ignored.
#'
#' @examples
#' # subset for example
#' CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
#' # Effect of ozone on CVD death
#' model1 <- casecross(
#'   cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
#'   data = CVDdaily
#' )
#' summary(model1)
#'
#' # works with "broom" style tidiers:
#' # data frame of estimate, std. error, p-value for each model term
#' # similar to "summary", but in a dataframe
#' tidy(model1)
#' # exponentiate the coefficient estimates
#' tidy(model1, exponentiate = TRUE)
#' # include confidence intervals in output
#' tidy(model1, conf.int = TRUE)
#' # change confidence interval amount
#' tidy(model1, conf.int = TRUE, conf.level = 0.9)
#' @return A tibble with the coefficient estimates
#' @export
tidy.casecross <- function(
  x,
  exponentiate = FALSE,
  conf.int = FALSE,
  conf.level = 0.95,
  ...
) {
  broom::tidy(
    x$cox_model,
    exponentiate = exponentiate,
    conf.int = conf.int,
    conf.level = conf.level,
    ...
  )
}

#' Construct a single row summary "glance" of a model, fit, or other object
#'
#' @param x model or other R object to convert to single-row data frame.
#' @param ... other arguments passed to methods.
#'
#' @examples
#' # subset for example
#' CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
#' # Effect of ozone on CVD death
#' model1 <- casecross(
#'   cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
#'   data = CVDdaily
#' )
#' summary(model1)
#' # one-line summary for each model
#' glance(model1)
#' @return A tibble with the one line summary
#' @export
glance.casecross <- function(x, ...) {
  broom::glance(x$cox_model, ...)
}

#' Augment
#'
#' Add the fitted values and residuals to the data of a `casecross` object.
#'
#' @param x Model object or other R object with information to append to
#'  observations.
#' @param ... Addition arguments to augment method.
#'
#' @return A tibble with the model object
#' @export
augment.casecross <- function(x, ...) {
  broom::augment(x$cox_model, ...)
}

#' Tidy a cosinor or monthly model
#'
#' `tidy()`, `glance()` and `augment()` methods for objects produced by
#' [cosinor()] and [monthglm()]. They use the \pkg{broom} methods for the
#' underlying [glm()] model.
#'
#' @param x a `Cosinor` object produced by [cosinor()], or a `monthglm` object
#'   produced by [monthglm()].
#' @param ... further arguments passed to [broom::tidy.glm()],
#'   [broom::glance.glm()] or [broom::augment.glm()], such as `conf.int` or
#'   `exponentiate`.
#' @returns `tidy()` returns a tibble with one row per regression coefficient,
#'   `glance()` a tibble with one row of model statistics, and `augment()` a
#'   tibble with one row per observation.
#' @seealso [cosinor()] [monthglm()]
#' @examples
#' res <- cosinor(
#'   cvd ~ 1,
#'   date = "month",
#'   data = CVD,
#'   type = "monthly",
#'   family = poisson(),
#'   offsetmonth = TRUE
#' )
#' tidy(res)
#' glance(res)
#' augment(res)
#'
#' mmodel <- monthglm(cvd ~ 1, data = CVD, family = poisson())
#' # rate ratios
#' tidy(mmodel, exponentiate = TRUE, conf.int = TRUE)
#' @name glm_tidiers
NULL

#' @rdname glm_tidiers
#' @export
tidy.Cosinor <- function(x, ...) {
  broom::tidy(x$glm, ...)
}

#' @rdname glm_tidiers
#' @export
glance.Cosinor <- function(x, ...) {
  broom::glance(x$glm, ...)
}

#' @rdname glm_tidiers
#' @export
augment.Cosinor <- function(x, ...) {
  broom::augment(x$glm, ...)
}

#' @rdname glm_tidiers
#' @export
tidy.monthglm <- function(x, ...) {
  broom::tidy(x$glm, ...)
}

#' @rdname glm_tidiers
#' @export
glance.monthglm <- function(x, ...) {
  broom::glance(x$glm, ...)
}

#' @rdname glm_tidiers
#' @export
augment.monthglm <- function(x, ...) {
  broom::augment(x$glm, ...)
}

#' Tidy a non-stationary cosinor
#'
#' `tidy()`, `glance()` and `augment()` methods for objects produced by
#' [nscosinor()].
#'
#' @inheritParams print.nsCosinor
#' @param conf.level level of the interval calculated from the MCMC samples.
#' @param data data frame that was given to [nscosinor()]. The estimates are
#'   added to its columns. If it is `NULL` (default), they are added to the time
#'   of the observations.
#' @param ... not used, for compatibility with the generic functions.
#' @returns
#'   `tidy()` returns a tibble with one row per parameter: the standard error of
#'   the noise (`std.error`), and the standard error, phase in radians and
#'   amplitude of each seasonal cycle. The columns are `term`, `mean`, `lower`
#'   and `upper`. The mean and interval of the phase are calculated with
#'   [ci_phase()], as the phase is circular.
#'
#'   `glance()` returns a tibble with one row and the columns:
#'   * `nobs`: number of observations.
#'   * `n.cycles`: number of seasonal cycles.
#'   * `n.samples`: number of MCMC samples after the burn-in.
#'   * `min.ess`: smallest effective sample size of the standard errors and
#'     amplitudes, see [coda::effectiveSize()]. A small value means that more
#'     MCMC samples are needed.
#'   * `sigma`: mean standard error of the noise.
#'
#'   `augment()` returns a tibble with one row per observation and the columns
#'   `.fitted`, `.lower` and `.upper` (fitted values with the interval at the
#'   `alpha` level given to [nscosinor()]), `.trend`, `.season` (sum of the
#'   seasonal cycles) and `.resid`.
#' @seealso [nscosinor()] [summary.nsCosinor()]
#' @examples
#' # few iterations to keep the example fast, use several thousand in an analysis
#' res <- nscosinor(
#'   data = CVD,
#'   response = "adj",
#'   cycles = 12,
#'   niters = 60,
#'   burnin = 20,
#'   tau = c(10, 50)
#' )
#' tidy(res)
#' glance(res)
#' augment(res)
#' augment(res, data = CVD)
#' @name nscosinor_tidiers
NULL

#' @rdname nscosinor_tidiers
#' @export
tidy.nsCosinor <- function(x, conf.level = 0.95, ...) {
  check_if_btn_0_1(conf.level)
  alpha <- 1 - conf.level
  terms <- colnames(x$chains)
  estimates <- lapply(terms, function(term) {
    samples <- as.vector(x$chains[, term])
    if (startsWith(term, "phase")) {
      return(ci_phase(samples, alpha = alpha))
    }
    tibble::tibble(
      mean = mean(samples),
      lower = quantile_dbl(samples, probs = alpha / 2),
      upper = quantile_dbl(samples, probs = 1 - alpha / 2)
    )
  })
  tibble::tibble(term = terms, do.call(rbind, estimates))
}

#' @rdname nscosinor_tidiers
#' @export
glance.nsCosinor <- function(x, ...) {
  # the effective sample size is not defined for a circular phase
  linear <- !startsWith(colnames(x$chains), "phase")
  tibble::tibble(
    nobs = x$n,
    n.cycles = length(x$cycles),
    n.samples = nrow(x$chains),
    min.ess = min(coda::effectiveSize(x$chains[, linear])),
    sigma = mean(x$chains[, "std.error"])
  )
}

#' @rdname nscosinor_tidiers
#' @export
augment.nsCosinor <- function(x, data = NULL, ...) {
  if (is.null(data)) {
    data <- data.frame(time = x$time)
  }
  if (nrow(data) != x$n) {
    cli::cli_abort(
      c(
        "{.arg data} must have one row per observation of the model.",
        "x" = "We see {nrow(data)} row{?s} and {x$n} observation{?s}."
      )
    )
  }
  tibble::tibble(
    tibble::as_tibble(data),
    .fitted = x$fitted.values$mean,
    .lower = x$fitted.values$lower,
    .upper = x$fitted.values$upper,
    .trend = x$trend$mean,
    .season = x$oseason$mean,
    .resid = x$residuals
  )
}

#' Tidy a test of non-linearity
#'
#' `tidy()` and `glance()` methods for objects produced by [nonlintest()]. Both
#' return the same tibble, as the \pkg{broom} methods for other tests do.
#'
#' @inheritParams print.nonlintest
#' @param ... not used, for compatibility with the generic functions.
#' @returns a tibble with one row and the columns:
#'   * `statistic`: total area of the third-order moment outside the test limits.
#'   * `std.statistic`: `statistic` divided by its standard deviation.
#'   * `null.median`, `null.upper`: median and upper limit of the area for a
#'     linear series.
#'   * `p.value`: bootstrap p-value.
#' @seealso [nonlintest()]
#' @examples
#' test_res <- nonlintest(data = CVD$cvd, n.lag = 4, n.boot = 50)
#' tidy(test_res)
#' @name nonlintest_tidiers
NULL

#' @rdname nonlintest_tidiers
#' @export
tidy.nonlintest <- function(x, ...) {
  tibble::tibble(
    statistic = x$stats$outside,
    std.statistic = x$stats$stan,
    null.median = x$stats$median,
    null.upper = unname(x$stats$upper),
    p.value = x$stats$pvalue
  )
}

#' @rdname nonlintest_tidiers
#' @export
glance.nonlintest <- tidy.nonlintest
