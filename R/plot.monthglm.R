#' Plot of Monthly Estimates
#'
#' `r lifecycle::badge("deprecated")` Soft-deprecated in favour of
#' [autoplot.monthglm()], which returns a ggplot object. The base R [plot()]
#' will still work, but we recommend using [autoplot.monthglm()].
#'
#' @param x a `monthglm` object produced by [monthglm()].
#' @param alpha statistical significance level of confidence intervals.
#' @param ylim y coordinates ranges (the default is NULL, and the limits are
#' automatically calculated).
#' @param xlab,ylab x and y labels. Defaults is no label: "".
#' @param \dots additional arguments passed to [plot()].
#' @returns Plot of the estimated from a generalized linear model with a
#'   categorical variable of month.
#' @author Adrian Barnett \email{a.barnett@qut.edu.au}
#' @seealso [autoplot.monthglm()], [monthglm()]
#' @examples
#' \donttest{
#' mmodel <- monthglm(
#'   formula = cvd ~ 1,
#'   data = CVD,
#'   family = poisson(),
#'   offsetpop = expression(pop / 100000),
#'   offsetmonth = TRUE,
#'   refmonth = 6
#' )
#' # Recommended:
#' autoplot(mmodel)
#' # Still works, but deprecated:
#' plot(mmodel)
#' }
#'
#' @export
plot.monthglm <- function(
  x,
  alpha = 0.05,
  ylim = NULL,
  xlab = "",
  ylab = "",
  ...
) {
  lifecycle::deprecate_warn(
    when = "0.3.17",
    what = "plot.monthglm()",
    details = c(
      "Use `autoplot()` for a ggplot object you can extend:",
      i = "  autoplot(x) + ggplot2::labs(x = ..., y = ...)"
    )
  )
  # the whole list of settable par's.
  op <- par(no.readonly = TRUE)
  ## y-axis limits
  if (!is.null(ylim)) {
    this.y.lim <- ylim
  }
  ## Create CIs
  refer <- NA # reference level - only used for binomial or poisson
  z <- stats::qnorm(1 - (alpha / 2))
  s <- summary(x$glm)
  type <- as.character(x$call$family)[1]
  out <- as.data.frame(matrix(data = NA, nrow = nrow(s$coef), ncol = 3))
  names(out) <- c('mean', 'lower', 'upper')
  row.names(out) <- row.names(s$coef)
  out$mean <- s$coef[, 1]
  out$lower <- s$coef[, 1] - (z * s$coef[, 2])
  out$upper <- s$coef[, 1] + (z * s$coef[, 2])

  ## Exponentiate the results if rate or odds ratio
  if (type == "poisson" || type == "quasipoisson" || type == "binomial") {
    out$mean <- exp(out$mean)
    out$lower <- exp(out$lower)
    out$upper <- exp(out$upper)
    refer <- 1
  }
  index <- grep("months", row.names(out), ignore.case = TRUE, value = FALSE)
  toplot <- out[index, ] # Select months

  ## Get month names
  compress <- gsub("months", "", row.names(toplot), fixed = TRUE)
  order <- match(compress, month.abb)

  ## plot
  ymin <- min(c(toplot$lower, refer), na.rm = TRUE) # include reference
  ymax <- max(c(toplot$upper, refer), na.rm = TRUE) # include reference
  if (is.null(ylim)) {
    this.y.lim <- c(ymin, ymax)
  }
  plot(
    order,
    toplot$mean,
    xaxt = 'n',
    ylim = this.y.lim,
    xlim = c(1, 12),
    xlab = xlab,
    ylab = ylab,
    ...
  )
  month.lab <- vector(mode = 'character', length = nrow(toplot))
  for (i in seq_len(nrow(toplot))) {
    lines(c(order[i], order[i]), c(toplot$lower[i], toplot$upper[i]))
    months.num <- keep_month_numbers(row.names(toplot)[i]) # replaced `nochars`
    month.lab[i] <- month.abb[months.num]
  }
  month.lab <- substr(month.abb, 1, 1)
  axis(side = 1, labels = month.lab, at = 1:12)
  if (type == "poisson" || type == "quasipoisson" || type == "binomial") {
    lines(c(1, 12), c(1, 1), lty = 2) # reference list
    points(x$call$refmonth, 1) # reference point
  }
  on.exit(par(op)) # restore graphic settings
}

#' Plot the monthly estimates from [monthglm()]
#'
#' Returns a ggplot of the per-month coefficient estimates from a
#' [monthglm()] fit, with a confidence interval per month and (for
#' Poisson/binomial families) a horizontal reference line at the rate /
#' odds ratio of 1.
#'
#' @param object a `monthglm` object produced by [monthglm()].
#' @param alpha statistical significance level for the confidence
#'   intervals (default 0.05).
#' @param ... unused, for S3 generic compatibility.
#' @returns a ggplot object.
#' @author Nicholas Tierney
#' @seealso [monthglm()]
#' @examples
#' \donttest{
#' mmodel <- monthglm(
#'   formula = cvd ~ 1,
#'   data = CVD,
#'   family = poisson(),
#'   offsetpop = expression(pop / 100000),
#'   offsetmonth = TRUE,
#'   refmonth = 6
#' )
#' autoplot(mmodel)
#' autoplot(mmodel) + ggplot2::labs(x = "Month", y = "Rate ratio")
#' }
#' @export
autoplot.monthglm <- function(object, alpha = 0.05, ...) {
  term <- NULL
  check_if_monthglm(object)
  month_num <- mean <- lower <- upper <- NULL
  glm_summary <- summary(object$glm)
  coefs <- as.data.frame(glm_summary$coefficients)
  estimate_mean <- coefs$Estimate
  estimate_std_err <- coefs$`Std. Error`
  z_stat <- stats::qnorm(1 - alpha / 2)
  z_stat_std_err <- z_stat * estimate_std_err

  type <- as.character(object$call$family)[1]

  out <- data.frame(
    term = rownames(coefs),
    mean = estimate_mean,
    lower = estimate_mean - z_stat_std_err,
    upper = estimate_mean + z_stat_std_err
  ) |>
    subset(
      subset = grepl("months", term)
    ) |>
    transform(
      month_num = match(gsub("months", "", term, fixed = TRUE), month.abb)
    )

  exp_family <- type %in% c("poisson", "quasipoisson", "binomial")
  if (exp_family) {
    out <- transform(
      out,
      mean = exp(mean),
      lower = exp(lower),
      upper = exp(upper)
    )
  }

  p <- ggplot2::ggplot(
    out,
    ggplot2::aes(
      x = month_num,
      y = mean,
      ymin = lower,
      ymax = upper
    )
  ) +
    ggplot2::geom_pointrange() +
    ggplot2::scale_x_continuous(
      breaks = 1:12,
      labels = substr(month.abb, 1, 1),
      limits = c(1, 12)
    ) +
    ggplot2::labs(
      x = "Month",
      y = ""
    ) +
    ggplot2::theme_bw()

  if (exp_family) {
    p <- p +
      ggplot2::geom_hline(yintercept = 1, linetype = 2) +
      ggplot2::annotate(
        "point",
        x = object$call$refmonth,
        y = 1,
        shape = 1
      )
  }
  p
}
