# Tidy a non-stationary cosinor

[`tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`glance()`](https://generics.r-lib.org/reference/glance.html) and
[`augment()`](https://generics.r-lib.org/reference/augment.html) methods
for objects produced by [`nscosinor()`](nscosinor.md).

## Usage

``` r
# S3 method for class 'nsCosinor'
tidy(x, conf.level = 0.95, ...)

# S3 method for class 'nsCosinor'
glance(x, ...)

# S3 method for class 'nsCosinor'
augment(x, data = NULL, ...)
```

## Arguments

- x:

  a `nsCosinor` object produced by [`nscosinor()`](nscosinor.md).

- conf.level:

  level of the interval calculated from the MCMC samples.

- ...:

  not used, for compatibility with the generic functions.

- data:

  data frame that was given to [`nscosinor()`](nscosinor.md). The
  estimates are added to its columns. If it is `NULL` (default), they
  are added to the time of the observations.

## Value

[`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns a
tibble with one row per parameter: the standard error of the noise
(`std.error`), and the standard error, phase in radians and amplitude of
each seasonal cycle. The columns are `term`, `mean`, `lower` and
`upper`. The mean and interval of the phase are calculated with
[`ciPhase()`](ciPhase.md), as the phase is circular.

[`glance()`](https://generics.r-lib.org/reference/glance.html) returns a
tibble with one row and the columns:

- `nobs`: number of observations.

- `n.cycles`: number of seasonal cycles.

- `n.samples`: number of MCMC samples after the burn-in.

- `min.ess`: smallest effective sample size of the standard errors and
  amplitudes, see
  [`coda::effectiveSize()`](https://rdrr.io/pkg/coda/man/effectiveSize.html).
  A small value means that more MCMC samples are needed.

- `sigma`: mean standard error of the noise.

[`augment()`](https://generics.r-lib.org/reference/augment.html) returns
a tibble with one row per observation and the columns `.fitted`,
`.lower` and `.upper` (fitted values with the interval at the `alpha`
level given to [`nscosinor()`](nscosinor.md)), `.trend`, `.season` (sum
of the seasonal cycles) and `.resid`.

## See also

[`nscosinor()`](nscosinor.md)
[`summary.nsCosinor()`](summary.nsCosinor.md)

## Examples

``` r
# few iterations to keep the example fast, use several thousand in an analysis
res <- nscosinor(
  data = CVD,
  response = "adj",
  cycles = 12,
  niters = 60,
  burnin = 20,
  tau = c(10, 50)
)
tidy(res)
#> # A tibble: 4 × 4
#>   term           mean    lower   upper
#>   <chr>         <dbl>    <dbl>   <dbl>
#> 1 std.error   113.    102.     124.   
#> 2 std.season1   0.111   0.0720   0.149
#> 3 phase1        0.167   0.0839   0.258
#> 4 amplitude1  206.    187.     230.   
glance(res)
#> # A tibble: 1 × 5
#>    nobs n.cycles n.samples min.ess sigma
#>   <int>    <int>     <int>   <dbl> <dbl>
#> 1   168        1        40    2.49  113.
augment(res)
#> # A tibble: 168 × 7
#>     time .fitted .lower .upper .trend .season .resid
#>    <dbl>   <dbl>  <dbl>  <dbl>  <dbl>   <dbl>  <dbl>
#>  1 1987    1588.  1522.  1636.  1425.   163.   210. 
#>  2 1987.   1606.  1516.  1667.  1425.   182.  -127. 
#>  3 1987.   1573.  1471.  1649.  1424.   149.   -32.6
#>  4 1987.   1497.  1396.  1561.  1424.    72.7  -21.3
#>  5 1987.   1398.  1332.  1444.  1423.   -25.8   23.1
#>  6 1987.   1305.  1264.  1345.  1423.  -119.    30.7
#>  7 1988.   1244.  1189.  1289.  1423.  -178.    76.3
#>  8 1988.   1234.  1171.  1289.  1422.  -188.    67.1
#>  9 1988.   1278.  1223.  1344.  1422.  -144.    20.9
#> 10 1988.   1365.  1306.  1428.  1421.   -55.9   41.6
#> # ℹ 158 more rows
augment(res, data = CVD)
#> # A tibble: 168 × 14
#>     year month yrmon   cvd  tmpd    pop ndaysmonth   adj .fitted .lower .upper
#>    <dbl> <dbl> <dbl> <dbl> <dbl>  <dbl>      <dbl> <dbl>   <dbl>  <dbl>  <dbl>
#>  1  1987     1 1987   1831  54.8 429474         31 1798.   1588.  1522.  1636.
#>  2  1987     2 1987.  1361  58.0 429474         28 1479.   1606.  1516.  1667.
#>  3  1987     3 1987.  1569  59.0 429474         31 1541.   1573.  1471.  1649.
#>  4  1987     4 1987.  1454  64.0 429474         30 1475.   1497.  1396.  1561.
#>  5  1987     5 1987.  1447  65.1 429474         31 1421.   1398.  1332.  1444.
#>  6  1987     6 1987.  1316  66.2 429474         30 1335.   1305.  1264.  1345.
#>  7  1987     7 1988.  1345  67.8 429474         31 1321.   1244.  1189.  1289.
#>  8  1987     8 1988.  1325  69.8 429474         31 1301.   1234.  1171.  1289.
#>  9  1987     9 1988.  1280  71.3 429474         30 1299.   1278.  1223.  1344.
#> 10  1987    10 1988.  1433  69.7 429474         31 1407.   1365.  1306.  1428.
#> # ℹ 158 more rows
#> # ℹ 3 more variables: .trend <dbl>, .season <dbl>, .resid <dbl>
```
