
<!-- README.md is generated from README.Rmd. Please edit that file -->

# season <img src="man/figures/logo.png" align="right" height="139" alt="" />

<!-- badges: start -->

![CRAN Status Badge](https://www.r-pkg.org/badges/version/season) ![CRAN
Downloads Each Month](https://cranlogs.r-pkg.org/badges/season)
[![R-CMD-check](https://github.com/agbarnett/season/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/agbarnett/season/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/agbarnett/season/graph/badge.svg)](https://app.codecov.io/gh/agbarnett/season)
<!-- badges: end -->

R package to run seasonal analyses in time series. For details see our
book “Analysing Seasonal Health Data” (2010)
<https://link.springer.com/book/10.1007/978-3-642-10748-1>.

# Installation

You can install `season` via the
[R-Universe](https://agbarnett.r-universe.dev/season)

``` r
install.packages('season', repos = c('https://agbarnett.r-universe.dev', 'https://cloud.r-project.org'))
```

# Example usage

``` r
library(season)
#> 
#> Attaching package: 'season'
#> The following objects are masked _by_ '.GlobalEnv':
#> 
#>     invyrfraction, invyrfraction_chr, invyrfraction_num
```

Useful functions of `season` are:

- `casecross()` for case-crossover analysis
- `nscosinor()` to estimate non-stationary seasonal patterns using the
  Kalman filter
- `nonlintest()` for a time domain test of non-linearity

Accompanying each of these functions are
[broom](https://broom.tidymodels.org/) tidiers (`tidy()`, `glance()`,
`augment()`), and some of the models have summary plots that you can see
using `autoplot()`

Let’s run a quick demonstration of these

## `casecross()`: case-crossover analysis

``` r
CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))

head(CVDdaily)
#>          date cvd      dow  tmpd   o3mean   o3tmean Mon Tue Wed Thu Fri Sat
#> 3  1987-01-01  55 Thursday 54.50 -16.0073 -15.89619   0   0   0   1   0   0
#> 5  1987-01-02  73   Friday 58.50 -11.6595 -11.19102   0   0   0   0   1   0
#> 9  1987-01-03  64 Saturday 55.25 -10.3241 -10.51787   0   0   0   0   0   1
#> 12 1987-01-04  57   Sunday 54.75 -18.6471 -18.27014   0   0   0   0   0   0
#> 15 1987-01-05  56   Monday 54.50 -17.5291 -17.13201   1   0   0   0   0   0
#> 18 1987-01-06  65  Tuesday 49.75 -22.7846 -22.74711   0   1   0   0   0   0
#>    month winter spring summer autumn
#> 3      1      1      0      0      0
#> 5      1      1      0      0      0
#> 9      1      1      0      0      0
#> 12     1      1      0      0      0
#> 15     1      1      0      0      0
#> 18     1      1      0      0      0

# Effect of ozone on CVD death
casecross_cvd <- casecross(
  cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily
)
summary(casecross_cvd)
#> ── Time-stratified case-crossover ──────────────────────────────────────────────
#> Stratum length: 28 days
#> Total number of cases: 17502
#> Number of case days with available control days: 364
#> Average number of control days per case day: 23.2
#> 
#> ── Parameter estimates ─────────────────────────────────────────────────────────
#>              coef  exp(coef)   se(coef)       z Pr(>|z|)  
#> o3mean -0.0028826  0.9971215  0.0011290 -2.5533  0.01067 *
#> tmpd    0.0014614  1.0014625  0.0019810  0.7377  0.46070  
#> Mon     0.0427334  1.0436596  0.0289428  1.4765  0.13982  
#> Tue     0.0579107  1.0596204  0.0287727  2.0127  0.04415 *
#> Wed    -0.0100080  0.9900419  0.0291719 -0.3431  0.73155  
#> Thu    -0.0167903  0.9833499  0.0294559 -0.5700  0.56867  
#> Fri     0.0272480  1.0276226  0.0291732  0.9340  0.35030  
#> Sat     0.0018558  1.0018576  0.0289001  0.0642  0.94880  
#> ---
#> Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

# broom tidiers
# tidy - one row per term, similar to `summary()`
#summary(casecross_cvd)
# glance - one row summary of model
#glance(casecross_cvd)

# augment - add model predictions back on to data
#augment(casecross_cvd)
```

## `nscosinor()` to estimate non-stationary seasonal patterns using the Kalman filter

``` r
f <- c(12)
tau <- c(10, 50)
res12 <- nscosinor(
  data = CVD,
  response = 'adj',
  cycles = f,
  niters = 200,
  burnin = 50,
  tau = tau
)
#> Sampling ■■■■■■■■■ 25% | ETA: 5sSampling ■■■■■■■■■■■■■■■■ 50% | ETA: 3sSampling
#> ■■■■■■■■■■■■■■■■■■■■■■■ 75% | ETA: 2s
summary(res12)
#> ── Non-stationary cosinor ──────────────────────────────────────────────────────
#> Number of MCMC samples: 150
#> Mean and 95% confidence interval from the MCMC chains
#> 
#> ── Standard deviations ─────────────────────────────────────────────────────────
#>                      mean   lower  upper
#> Residual            113.2   101.5  126.6
#> Season (cycle = 12) 0.155 0.07307 0.2069
#> 
#> ── Amplitude and phase ─────────────────────────────────────────────────────────
#>                                 mean   lower  upper
#> Amplitude (cycle = 12)         205.9     179  227.2
#> Phase in radians (cycle = 12) 0.1609 0.04792 0.2592

# broom tidiers
#tidy(res12)

#autoplot(res12)
```

## `nonlintest()` for a time domain test of non-linearity

``` r
test_res <- nonlintest(data = CVD$cvd, n.lag = 4, n.boot = 1000)
test_res
#> ── Third-order moment outside the test limits ──────────────────────────────────
#> Largest difference is zero
#> Largest negative difference: -321545.8
#>   at lags: (2, 2)
#> 
#> ── Bootstrap test of non-linearity ─────────────────────────────────────────────
#> Total area outside the test limits:
#>  observed   obs/SD median-null 95%-null p-value
#>    510084 1.024225           0  1314275   0.139
#autoplot(test_res)
```

## Other helper functions

use `invyrfraction_num/chr` to invert a fraction of the year or hour to
a useful time scale:

``` r
year_frac <- c(0, 0.5, 0.99)
invyrfraction_num(year_frac, type = "weekly")
#> [1]  1.00 27.00 52.48
invyrfraction_chr(year_frac, type = "weekly")
#> [1] "Week = 1"    "Week = 27"   "Week = 52.5"

invyrfraction_num(year_frac, type = "daily")
#> [1]   1.0000 183.6250 362.5975
invyrfraction_chr(year_frac, type = "daily")
#> [1] "Month = January , day = 1"   "Month = July , day = 2"     
#> [3] "Month = December , day = 28"

invyrfraction_num(year_frac, type = "monthly")
#> [1]  1.00  7.00 12.88
invyrfraction_chr(year_frac, type = "monthly")
#> [1] "Month = 1"    "Month = 7"    "Month = 12.9"
```

Estimate a periodogram using the fast Fourier transform (`fft`).

``` r
p <- peri(CVD$cvd)
p
#> # A tibble: 85 × 5
#>        peri freq_radians freq_cycles      amp phase
#>       <dbl>        <dbl>       <dbl>    <dbl> <dbl>
#>  1 6.30e-25       0             NA   8.66e-14 0    
#>  2 3.10e+ 5       0.0374       168   6.07e+ 1 0.357
#>  3 9.27e+ 4       0.0748        84   3.32e+ 1 0.641
#>  4 2.83e+ 4       0.112         56   1.83e+ 1 2.12 
#>  5 7.04e+ 3       0.150         42   9.16e+ 0 2.96 
#>  6 3.85e+ 4       0.187         33.6 2.14e+ 1 3.23 
#>  7 4.46e+ 2       0.224         28   2.30e+ 0 1.65 
#>  8 1.02e+ 5       0.262         24   3.48e+ 1 2.70 
#>  9 1.90e+ 4       0.299         21   1.50e+ 1 0.846
#> 10 1.18e+ 4       0.337         18.7 1.18e+ 1 2.45 
#> # ℹ 75 more rows
#autoplot(p)
```

For full details see the [season
website](https://agbarnett.github.io/season/index.html).

# Acknowledgements

Thanks to Beth Barnett for the artwork used in the hex badge.
