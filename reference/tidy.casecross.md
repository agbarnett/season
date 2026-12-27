# Tidy a casecross object

This implements the tidy method for
[`broom::tidy.coxph()`](https://broom.tidymodels.org/reference/tidy.coxph.html).

## Usage

``` r
# S3 method for class 'casecross'
tidy(x, exponentiate, conf.int, conf.level, ...)
```

## Arguments

- x:

  A `casecross` object returned from
  [`survival::coxph()`](https://rdrr.io/pkg/survival/man/coxph.html).

- exponentiate:

  Logical indicating whether or not to exponentiate the coefficient
  estimates. This is typical for logistic and multinomial regressions,
  but a bad idea if there is no log or logit link. Defaults to FALSE.

- conf.int:

  Logical indicating whether or not to include a confidence interval in
  the tidied output. Defaults to FALSE.

- conf.level:

  The confidence level to use for the confidence interval if conf.int =
  TRUE. Must be strictly greater than 0 and less than 1. Defaults to
  0.95, which corresponds to a 95 percent confidence interval.

- ...:

  For [`tidy()`](https://generics.r-lib.org/reference/tidy.html),
  additional arguments passed to `summary(x, ...)`. Otherwise ignored.

## Value

A tibble with the coefficient estimates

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

# works with "broom" style tidiers:
# data frame of estimate, std. error, p-value for each model term
# similar to "summary", but in a dataframe
tidy(model1)
#> # A tibble: 8 × 5
#>   term   estimate std.error statistic p.value
#>   <chr>     <dbl>     <dbl>     <dbl>   <dbl>
#> 1 o3mean -0.00288   0.00113   -2.55    0.0107
#> 2 tmpd    0.00146   0.00198    0.738   0.461 
#> 3 Mon     0.0427    0.0289     1.48    0.140 
#> 4 Tue     0.0579    0.0288     2.01    0.0441
#> 5 Wed    -0.0100    0.0292    -0.343   0.732 
#> 6 Thu    -0.0168    0.0295    -0.570   0.569 
#> 7 Fri     0.0272    0.0292     0.934   0.350 
#> 8 Sat     0.00186   0.0289     0.0642  0.949 
# exponentiate the coefficient estimates
tidy(model1, exponentiate = TRUE)
#> # A tibble: 8 × 5
#>   term   estimate std.error statistic p.value
#>   <chr>     <dbl>     <dbl>     <dbl>   <dbl>
#> 1 o3mean -0.00288   0.00113   -2.55    0.0107
#> 2 tmpd    0.00146   0.00198    0.738   0.461 
#> 3 Mon     0.0427    0.0289     1.48    0.140 
#> 4 Tue     0.0579    0.0288     2.01    0.0441
#> 5 Wed    -0.0100    0.0292    -0.343   0.732 
#> 6 Thu    -0.0168    0.0295    -0.570   0.569 
#> 7 Fri     0.0272    0.0292     0.934   0.350 
#> 8 Sat     0.00186   0.0289     0.0642  0.949 
# include confidence intervals in output
tidy(model1, conf.int = TRUE)
#> # A tibble: 8 × 5
#>   term   estimate std.error statistic p.value
#>   <chr>     <dbl>     <dbl>     <dbl>   <dbl>
#> 1 o3mean -0.00288   0.00113   -2.55    0.0107
#> 2 tmpd    0.00146   0.00198    0.738   0.461 
#> 3 Mon     0.0427    0.0289     1.48    0.140 
#> 4 Tue     0.0579    0.0288     2.01    0.0441
#> 5 Wed    -0.0100    0.0292    -0.343   0.732 
#> 6 Thu    -0.0168    0.0295    -0.570   0.569 
#> 7 Fri     0.0272    0.0292     0.934   0.350 
#> 8 Sat     0.00186   0.0289     0.0642  0.949 
# change confidence interval amount
tidy(model1, conf.int = TRUE)
#> # A tibble: 8 × 5
#>   term   estimate std.error statistic p.value
#>   <chr>     <dbl>     <dbl>     <dbl>   <dbl>
#> 1 o3mean -0.00288   0.00113   -2.55    0.0107
#> 2 tmpd    0.00146   0.00198    0.738   0.461 
#> 3 Mon     0.0427    0.0289     1.48    0.140 
#> 4 Tue     0.0579    0.0288     2.01    0.0441
#> 5 Wed    -0.0100    0.0292    -0.343   0.732 
#> 6 Thu    -0.0168    0.0295    -0.570   0.569 
#> 7 Fri     0.0272    0.0292     0.934   0.350 
#> 8 Sat     0.00186   0.0289     0.0642  0.949 
```
