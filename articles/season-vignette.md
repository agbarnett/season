# Season tutorial

`season` is a package to analyse seasonal data that I developed whilst
working on studies in environmental epidemiology. Here I describe some
of the key functions.

## Seasonal death data

We will use the data on the daily number of deaths from cardiovascular
disease (CVD) in people aged 75 and over in Los Angeles for the years
1987 to 2000. Below we load the data and then use `ggplot2` to draw a
boxplot of the daily death counts by month.

``` r

data(CVDdaily)
ggplot(
  data = CVDdaily,
  aes(
    x = factor(month),
    y = cvd
  )
) +
  geom_boxplot() +
  labs(
    x = "Month",
    y = "Daily number of CVD deaths"
  ) +
  theme_bw()
```

![](season-vignette_files/figure-html/boxplot-season-1.png)

There is a clear seasonal pattern, with more deaths in the winter months
and fewer in the summer. There’s also evidence of a greater variance in
the winter months, which we would expect in a count process, as the
variance is proportional to the mean.

### Plot of deaths over time

It is also useful to plot the data over time as below. To help show the
seasonal pattern, we create a vertical reference line for the first day
of each year. The plot shows the seasonal peak happened in every winter,
although the size of the peak varied between years.

``` r

years <- 1987:2001
Januarys <- paste0(years, "-01-01") |>
  as.Date(origin = "1970-01-01") |>
  as.numeric()

ggplot(
  CVDdaily,
  aes(
    x = as.numeric(date),
    y = cvd
  )
) +
  geom_line() +
  scale_x_continuous(
    breaks = Januarys,
    labels = years,
    expand = 0
  ) +
  labs(
    x = "Time",
    y = "Daily number of CVD deaths"
  ) +
  theme_bw() +
  theme(panel.grid.minor = element_blank())
```

![](season-vignette_files/figure-html/lineplot-time-1.png)

### Daily deaths and temperatures plot

Deaths increase in many countries around the world when the temperature
is outside an optimal range, with the optimal range varying by climate.
The plot below shows daily death counts against daily temperatures.
Increases in deaths are apparent at both low and high temperatures,
suggesting a non-linear association between temperature and
cardiovascular deaths.

``` r

ggplot(
  CVDdaily,
  aes(
    x = tmpd,
    y = cvd
  )
) +
  geom_point() +
  labs(
    x = "Temperature (degrees F)",
    y = "Daily number of CVD deaths"
  ) +
  theme_bw()
```

![](season-vignette_files/figure-html/scatterplot-death-temp-1.png)

## Regression model

We now examine the association between temperature and death using a
case-crossover model. This model compares the number of deaths on case
and control days, and only uses controls that are near the case day. By
choosing control days near case days, the model controls for long-term
trends and seasonal patterns. Below we use the default of cases and
controls selected from the same 28 day (4 week) windows. The model is
fitted using conditional logistic regression. The technical details are
in our book [Analysing Seasonal Health
Data](https://link.springer.com/book/10.1007/978-3-642-10748-1).

To model a non-linear effect for temperature, we first create a spline
for temperature with knots at 60 and 75 degrees Fahrenheit, which
essentially means we expect a change in the association around these
temperatures.

Deaths due to temperature can occur days after exposure. For example,
when a person has a heart attack on a hot day, is admitted to hospital
alive, but dies in hospital some days later. To account for this we
include a lag of 14 days. By using a lagged temperature we lose a few
observations at the start of the data, because we do not have
temperature data from the year 1986. We use the
[`dlnm`](https://CRAN.R-project.org/package=dlnm) library to create the
non-linear and lagged spline basis.

We include a categorical variable of day of the week, because there is
evidence that deaths vary by day of the week.

The model takes a short while to run.

``` r

# make a spline basis that has a lag and is non-linear
tmpd.basis <- crossbasis(
  CVDdaily$tmpd,
  # 14 day lag
  lag = 14,
  # 3 degrees of freedom for lag; ns = natural spline
  arglag = list(fun = "ns", df = 3),
  # knots at 65 and 75 degrees
  argvar = list(fun = "ns", knots = c(60, 75))
)
# add the spline basis variables to the data
CVDdaily <- cbind(CVDdaily, tmpd.basis[seq_len(nrow(CVDdaily)), ])
# create the regression formula
spline.names <- colnames(tmpd.basis)
formula <- paste(
  "cvd ~",
  paste(spline.names, collapse = " + "),
  "+ Mon + Tue + Wed + Thu + Fri + Sat"
)
model <- casecross(stats::as.formula(formula), data = CVDdaily)
summary(model)
#> ── Time-stratified case-crossover ──────────────────────────────────────────────
#> Stratum length: 28 days
#> Total number of cases: 229759
#> Number of case days with available control days: 5098
#> Average number of control days per case day: 23.2
#> 
#> ── Parameter estimates ─────────────────────────────────────────────────────────
#>             coef  exp(coef)   se(coef)       z  Pr(>|z|)    
#> v1.l1 -0.0208743  0.9793421  0.0118899 -1.7556  0.079152 .  
#> v1.l2 -0.0663624  0.9357917  0.0086566 -7.6661 1.773e-14 ***
#> v1.l3  0.0021780  1.0021804  0.0089441  0.2435  0.807604    
#> v2.l1 -0.1910121  0.8261226  0.0383520 -4.9805 6.342e-07 ***
#> v2.l2  0.0147493  1.0148586  0.0297401  0.4959  0.619938    
#> v2.l3 -0.0143021  0.9857997  0.0297497 -0.4807  0.630695    
#> v3.l1 -0.1501263  0.8605993  0.0233340 -6.4338 1.245e-10 ***
#> v3.l2  0.1174204  1.1245921  0.0177418  6.6183 3.633e-11 ***
#> v3.l3 -0.0580429  0.9436095  0.0188768 -3.0748  0.002106 ** 
#> Mon    0.0364313  1.0371030  0.0078202  4.6586 3.184e-06 ***
#> Tue    0.0182692  1.0184371  0.0078411  2.3299  0.019811 *  
#> Wed   -0.0113658  0.9886986  0.0078681 -1.4445  0.148586    
#> Thu   -0.0089981  0.9910423  0.0078569 -1.1452  0.252106    
#> Fri    0.0095997  1.0096460  0.0078558  1.2220  0.221711    
#> Sat    0.0149318  1.0150438  0.0078616  1.8993  0.057521 .  
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

This is a large study with just under 230,000 deaths and over 5,000 case
days. The coefficients are the log odds ratios. Here and elsewhere in
this vignette, the estimates are quoted to many decimal places, but when
presented in a paper we recommend using [these
guidelines](https://adc.bmj.com/content/100/7/608).

We can see there are more deaths on Monday compared with the reference
day of Sunday. The temperature estimates are hard to interpret and are
best shown by reconstructing the nine spline estimates in a plot.

#### Confidence intervals

The display above does not give confidence intervals for the log odds
ratios, but these can easily be created as follows (which gives 95%
confidence intervals).

``` r

confint(model$cox_model)
#>               2.5 %       97.5 %
#> v1.l1 -0.0441781242  0.002429512
#> v1.l2 -0.0833289446 -0.049395848
#> v1.l3 -0.0153520450  0.019708143
#> v2.l1 -0.2661806785 -0.115843505
#> v2.l2 -0.0435402932  0.073038815
#> v2.l3 -0.0726104439  0.044006183
#> v3.l1 -0.1958600798 -0.104392505
#> v3.l2  0.0826472273  0.152193613
#> v3.l3 -0.0950407498 -0.021045024
#> Mon    0.0211038533  0.051758652
#> Tue    0.0029008204  0.033637498
#> Wed   -0.0267868986  0.004055347
#> Thu   -0.0243972457  0.006401110
#> Fri   -0.0057973676  0.024996826
#> Sat   -0.0004766513  0.030340194
```

### Plot of the non-linear association between temperature and death

We use the coefficients and their variance–covariance matrix to
reconstruct a three-dimensional plot by lag and temperature. We examine
temperatures over the range 45 to 85 degrees Fahrenheit. The estimates
are centred using a reference temperature of 70 degrees.

``` r

# extract the coefficients and variance--covariance matrix for the spline terms
coef <- coefficients(model$cox_model)
index <- names(coef) %in% spline.names
coef <- coef[index]
vcov <- vcov(model$cox_model)[index, index]
for.plot <- crosspred(
  basis = tmpd.basis,
  coef = coef,
  vcov = vcov,
  at = seq(45, 85, 1),
  model.link = "log",
  cen = 70
)
par(mai = c(0.2, 0, 0, 0)) # reduce plot margins
plot(
  for.plot,
  xlab = "Temperature (degrees F)",
  zlab = "Odds ratio",
  ylab = "Lag (days)"
)
```

![](season-vignette_files/figure-html/plot-non-linear-temp-death-1.png)

The dominant feature is a large spike in deaths at high temperatures on
the same day of exposure (lag day zero).

### Plot of the temperature and death association averaging over all lags

Another useful plot is the overall change in risk which summarises the
results across all lags. The plot shows the mean odds (solid line) and
95% confidence interval (shaded area). We first put the estimates into a
`data.frame` so they can be used in `ggplot2`.

``` r

to.plot <- data.frame(
  temperature = for.plot$predvar,
  mean = for.plot$allRRfit,
  lower = for.plot$allRRlow,
  upper = for.plot$allRRhigh
)
ggplot(
  data = to.plot,
  aes(
    x = temperature,
    y = mean,
    ymin = lower,
    ymax = upper
  )
) +
  geom_hline(
    lty = 2,
    yintercept = 1
  ) + # horizontal reference line at no change in odds
  geom_ribbon(alpha = 0.3) +
  geom_line() +
  labs(
    x = "Temperature (degrees F)",
    y = "Odds ratio"
  ) +
  theme_bw()
```

![](season-vignette_files/figure-html/plot-temp-death-avg-1.png)

### Plot of the lagged temperature and death association for a specific temperature

We can also take a “slice” of the 3D plot to show the association on
each lagged day. The plot shows the mean odds (solid line) and 95%
confidence interval (shaded area).

``` r

for.plot <- crosspred(
  basis = tmpd.basis,
  coef = coef,
  vcov = vcov,
  at = 80,
  lag = c(0, 14),
  model.link = "log",
  cen = 70
)
to.plot <- data.frame(
  lag = for.plot$lag[1]:for.plot$lag[2],
  mean = as.numeric(for.plot$matRRfit),
  lower = as.numeric(for.plot$matRRlow),
  upper = as.numeric(for.plot$matRRhigh)
)
ggplot(
  data = to.plot,
  aes(
    x = lag,
    y = mean,
    ymin = lower,
    ymax = upper
  )
) +
  geom_hline(
    lty = 2,
    yintercept = 1
  ) + # horizontal reference line at no change in odds
  geom_ribbon(alpha = 0.3) +
  geom_line() +
  labs(
    x = "Lag (days)",
    y = "Odds ratio"
  ) +
  theme_bw()
```

![](season-vignette_files/figure-html/plot-crosspred-1.png)

The plot shows that the estimated risk is highest on the day of exposure
and generally declines with increasing lag.

## Non-stationary seasonal patterns

As shown in the second plot in this vignette, the seasonal pattern
appeared to vary from year-to-year, with larger peaks in some years.
This is a non-stationary seasonal pattern. We can model this pattern by
splitting the time series into a trend, seasonal pattern(s) and
residuals. Details on the method are available in this paper:
[Estimating trends and seasonality in coronary heart
disease](https://onlinelibrary.wiley.com/doi/10.1002/sim.1927).

We use the monthly data rather than the daily data because we are
primarily interested in seasonal patterns, and the daily data will take
much longer to run. We use the response variable of `adj` as this is the
adjusted monthly counts of CVD deaths which accounts for the differences
in month lengths (e.g., 28 or 29 days in February and 31 in January).

This model takes a few minutes to run because it uses Markov chain Monte
Carlo samples to estimate the model parameters.

``` r

set.seed(1234) # set the random seed to give repeatable results
f <- 12 # a single twelve month cycle
tau <- c(10, 50) # achieved via trial-and-error; small tau -> less variability
ns.season <- nscosinor(
  data = CVD,
  response = "adj",
  cycles = f,
  niters = 2000,
  burnin = 500,
  tau = tau,
  div = 1000
)
#> Sampling ■■■■■■■■■■■■■■■■                  50% | ETA:  9s
#> Sampling ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■  100% | ETA:  0s
summary_ns <- summary(ns.season)
summary_ns
#> ── Non-stationary cosinor ──────────────────────────────────────────────────────
#> Number of MCMC samples: 1500
#> Mean and 95% confidence interval from the MCMC chains
#> 
#> ── Standard deviations ─────────────────────────────────────────────────────────
#>                       mean   lower  upper
#> Residual             113.6   99.95  128.6
#> Season (cycle = 12) 0.1391 0.05806 0.3037
#> 
#> ── Amplitude and phase ─────────────────────────────────────────────────────────
#>                                mean   lower  upper
#> Amplitude (cycle = 12)        207.1   183.6  232.5
#> Phase in radians (cycle = 12) 0.172 0.05683 0.2931
plot(ns.season)
```

![](season-vignette_files/figure-html/ncosinor-1.png)

The estimated mean amplitude is 207, so on average there are 207 extra
deaths per month in the seasonal winter peak compared with the
year-round average. The 95% confidence interval for the peak is from 184
to 233 monthly deaths.

The plot shows the long-term non-linear trend and non-stationary
seasonal pattern. The seasonal peaks are higher in some years, including
1989 and 2000, which matches the above plot of the data.

#### Back transforming the phase

The phase, or timing of the seasonal peak, in the results above is given
in radians (on a scale of 0 to 2$`\pi`$). We can transform this to a
more useful time scale by transforming the summary statistics.

``` r

phasestats <- summary_ns$stats$phasestats
phase_months <- round(
  invyrfraction(phasestats / (2 * pi), type = "monthly", text = FALSE),
  2
)
cat("Mean phase = ", phase_months[1], " months.\n", sep = "")
#> Mean phase = 1.33 months.
cat("Lower 95% interval = ", phase_months[2], " months.\n", sep = "")
#> Lower 95% interval = 1.11 months.
cat("Upper 95% interval = ", phase_months[3], " months.\n", sep = "")
#> Upper 95% interval = 1.56 months.
```

The estimated peak in deaths is in January.

## Testing for non-linearity in time series

Another useful function is a test of non-linearity in time series using
the third-order moment. This is the non-linear extension of the more
familiar second-order tests of linearity, such as the autocorrelation
function. Here we check for any remaining non-linearity in the time
series of residuals from the non-stationary model of the seasonal
pattern in monthly CVD deaths. We check up to a lag of 12 months.

``` r

set.seed(1234) # set the random seed to give repeatable results
ntest.residuals <- nonlintest(
  ns.season$residuals,
  n.lag = 12,
  n.boot = 500
)
ntest.residuals
#> ── Third-order moment outside the test limits ──────────────────────────────────
#> Largest positive difference: 124454.8
#>   at lags: (1, 1)
#> Largest negative difference: -39073.51
#>   at lags: (1, 2)
#> 
#> ── Bootstrap test of non-linearity ─────────────────────────────────────────────
#> Total area outside the test limits:
#>  observed    obs/SD median-null 95%-null p-value
#>  202703.2 0.6844352    150754.9 683743.1   0.382
```

There is no evidence of remaining non-linearity in the residuals.

``` r

plot <- autoplot(
  ntest.residuals,
  plot = FALSE
)
plot +
  theme_bw() +
  labs(
    x = "Lag 1 (months)",
    y = "Lag 2 (months)"
  ) 
```

![](season-vignette_files/figure-html/plot-non-linear-resid-1.png)

The plot of the third order moment shows the lags with the strongest
non-linear interactions at (1,1) and (1,2).
