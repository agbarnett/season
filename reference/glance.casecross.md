# Construct a single row summary "glance" of a model, fit, or other object

Construct a single row summary "glance" of a model, fit, or other object

## Usage

``` r
# S3 method for class 'casecross'
glance(x, ...)
```

## Arguments

- x:

  model or other R object to convert to single-row data frame.

- ...:

  other arguments passed to methods.

## Value

A tibble with the one line summary

## Examples

``` r
# subset for example
CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
# Effect of ozone on CVD death
model1 <- casecross(
  cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily
)
summary(model1)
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
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
# one-line summary for each model
glance(model1)
#> # A tibble: 1 × 18
#>       n nevent statistic.log p.value.log statistic.sc p.value.sc statistic.wald
#>   <int>  <dbl>         <dbl>       <dbl>        <dbl>      <dbl>          <dbl>
#> 1  8815    365          20.4     0.00901         20.4    0.00888           20.4
#> # ℹ 11 more variables: p.value.wald <dbl>, statistic.robust <dbl>,
#> #   p.value.robust <dbl>, r.squared <dbl>, r.squared.max <dbl>,
#> #   concordance <dbl>, std.error.concordance <dbl>, logLik <dbl>, AIC <dbl>,
#> #   BIC <dbl>, nobs <dbl>
```
