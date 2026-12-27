#' Non-stationary Cosinor
#'
#' Decompose a time series using a non-stationary cosinor for the seasonal
#' pattern.
#'
#' This model is designed to decompose an equally spaced time series into a
#' trend, season(s) and noise. A seasonal estimate is estimated as
#' \eqn{s_t=A_t\cos(\omega_t-P_t)}, where *t* is time, \eqn{A_t} is the
#' non-stationary amplitude, \eqn{P_t} is the non-stationary phase and
#' \eqn{\omega_t} is the frequency.
#'
#' A non-stationary seasonal pattern is one that changes over time, hence this
#' model gives potentially very flexible seasonal estimates.
#'
#' The frequency of the seasonal estimate(s) are controlled by `cycle`.
#' The cycles should be specified in units of time. If the data is monthly,
#' then setting `lambda=1/12` and `cycles=12` will fit an annual
#' seasonal pattern. If the data is daily, then setting `lambda=`
#' `1/365.25` and `cycles=365.25` will fit an annual seasonal
#' pattern. Specifying `cycles=` `c(182.6,365.25)` will fit two
#' seasonal patterns, one with a twice-annual cycle, and one with an annual
#' cycle.
#'
#' The estimates are made using a forward and backward sweep of the Kalman
#' filter. Repeated estimates are made using Markov chain Monte Carlo (MCMC).
#' For this reason the model can take a long time to run. To give stable
#' estimates a reasonably long sample should be used (`niters`), and the
#' possibly poor initial estimates should be discarded (`burnin`).
#'
#' @param data Data frame. Assumes no missing data. Year and month columns are
#'  by default assumed to be "year", and "month", respectively. These can be
#'  specified with arguments `year_col` and `month_col`.
#' @param response character. Response variable.
#' @param cycles vector of cycles in units of time, e.g., for a six and twelve
#' month pattern `cycles=c(6,12)`.
#' @param niters total number of MCMC samples (default=1000).
#' @param burnin number of MCMC samples discarded as a burn-in (default=500).
#' @param tau vector of smoothing parameters, `tau[1]` for trend, `tau[2]` for
#'   1st seasonal parameter, `tau[3]` for 2nd seasonal parameter, etc. Larger
#'   values of tau allow more change between observations and hence a greater
#'   potential flexibility in the trend and season.
#' @param lambda distance between observations (lambda=1/12 for monthly data,
#' default).
#' @param div number of iterations between updates of the progress bar
#' (default=50).
#' @param monthly TRUE for monthly data.
#' @param alpha Statistical significance level used by the confidence
#' intervals.
#' @param year_col character. column referring to year. Default is "year".
#' @param month_col character. column referring to month. Default is "month".
#' @returns Returns an object of class "nsCosinor" with the following
#' parts:
#'   * call: the original call to the nscosinor function.
#'   * time: the year and month for monthly data.
#'   * trend: mean trend and 95\% confidence interval.
#'   * season: mean season(s) and 95\% confidence interval(s).
#'   * oseason: overall season(s) and 95\% confidence interval(s). This will
#'     be the same as `season` if there is only one seasonal cycle.
#'   * fitted: fitted values and 95\% confidence interval, based on trend +
#'     season(s).
#'   * residuals: residuals based on mean trend and season(s).
#'   * n: the length of the series.
#'   * chains: MCMC chains (of class mcmc) of variance estimates: standard
#'     error for overall noise (std.error), standard error for season(s)
#'     (std.season), phase(s) and amplitude(s).
#'   * cycles: vector of cycles in units of time.
#' @author Adrian Barnett \email{a.barnett@qut.edu.au}
#' @seealso [plot.nsCosinor()] [summary.nsCosinor()]
#' @references Barnett, A.G., Dobson, A.J. (2010) *Analysing Seasonal
#' Health Data*. Springer. \doi{doi:10.1007/978-3-642-10748-1}
#'
#' Barnett, A.G., Dobson, A.J. (2004) Estimating trends and seasonality in
#' coronary heart disease *Statistics in Medicine*. 23(22) 3505--23.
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
#' # autoplot replaces plot method - plot(res12)
#' autoplot(res12)
#'
#' @export
nscosinor <- function(
  data,
  response,
  cycles,
  niters = 1000,
  burnin = 500,
  tau,
  lambda = 1 / 12,
  div = 50,
  monthly = TRUE,
  alpha = 0.05,
  year_col = "year",
  month_col = "month"
) {
  resp <- data[[response]]

  if (monthly) {
    check_var_in_data(data, year_col)
    check_var_in_data(data, month_col)
    check_year_valid(data, year_col)
  }

  check_tau_cycles(tau, cycles)
  check_cycles(cycles)
  check_response_na(resp)
  check_burnin_iters(burnin, niters)

  n <- length(resp)
  k <- length(cycles)
  kk <- 2 * (k + 1)
  ## Get initial values
  good_inits <- nscosinor.initial(
    data = data,
    response = response,
    lambda = lambda,
    tau = tau,
    n.season = k
  )
  # Initial estimates of var theta
  var_theta <- sqrt(good_inits[1])

  # Initial estimate of lambda (w)
  w <- rep(good_inits[2], k)

  ## Empty chain matrices and assign initial values
  kalfil_results <- kalfil_iter(
    niters = niters,
    k = k,
    kk = kk,
    n = n,
    div = div,
    w = w,
    var_theta = var_theta,
    cycles = cycles,
    resp = resp,
    tau = tau,
    lambda = lambda
  )

  chain_var_theta <- kalfil_results$chain_var_theta
  chain_lower <- kalfil_results$chain_lower
  chain_alpha <- kalfil_results$chain_alpha
  chain_amp <- kalfil_results$chain_amp
  chain_phase <- kalfil_results$chain_phase
  chain_mean <- kalfil_results$chain_mean

  iters <- (burnin + 1):niters
  ## Get mean & percentiles of alpha (trend & season), & overall fitted values
  all_seasons <- chain_alpha$season_total[seq_len(n), iters]

  prob_lower <- alpha / 2
  prob_upper <- 1 - (alpha / 2)
  num_lower <- round((niters - burnin) * prob_lower)
  num_upper <- round((niters - burnin) * prob_upper)
  for_fitted <- all_seasons + chain_alpha$trend[seq_len(n), iters]

  alpha_draws <- chain_alpha$trend[seq_len(n), iters]
  trend <- draws_trend(alpha_draws, num_lower, num_upper)
  oseason <- draws_trend(all_seasons, num_lower, num_upper)
  new_fitted <- draws_trend(for_fitted, num_lower, num_upper)

  # get the right index out for the season, e.g., cycle = c(6, 12)
  season_nd <- lapply(chain_alpha$seasons, \(s) {
    draws_trend(s[seq_len(n), iters], num_lower, num_upper)
  })

  season <- do.call(cbind, season_nd)

  if (monthly) {
    time <- data[[year_col]] + (data[[month_col]] - 1) / 12
  } else {
    time <- seq_len(n)
  }

  ## Calculated fitted values and residuals
  fitted <- trend$mean + oseason$mean
  res <- resp - fitted # calculate the residuals
  ## original call with defaults (see amer package)
  call <- match_call_with_defaults(
    match.call(),
    sys.function(),
    values = list(niters = niters, burnin = burnin, tau = tau)
  )

  result <- list(
    call = call,
    time = time,
    trend = trend,
    season = season,
    oseason = oseason,
    fitted.values = new_fitted,
    residuals = res,
    n = n,
    chains = list(
      std.error = chain_var_theta,
      std.season = chain_lower,
      phase = chain_phase,
      amplitude = chain_amp
    )
  )

  chain_iters <- (burnin + 2):(niters + 1)
  result$chains <- coda::mcmc(
    cbind(
      result$chains$std.error[chain_iters],
      result$chains$std.season[chain_iters, ],
      result$chains$phase[chain_iters, ],
      result$chains$amplitude[chain_iters, ]
    ),
    start = burnin + 1
  )
  # Add the names
  colnames(result$chains) <- c(
    'std.error',
    paste0('std.season', seq_len(k)),
    paste0('phase', seq_len(k)),
    paste0('amplitude', seq_len(k))
  )
  result$cycles <- cycles
  class(result) <- c('nsCosinor', class(result))

  result
}
