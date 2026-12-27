# Tidy a non-stationary cosinor

[`tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`glance()`](https://generics.r-lib.org/reference/glance.html) and
[`augment()`](https://generics.r-lib.org/reference/augment.html) methods
for objects produced by
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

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

  a `nsCosinor` object produced by
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

- conf.level:

  level of the interval calculated from the MCMC samples.

- ...:

  not used, for compatibility with the generic functions.

- data:

  data frame that was given to
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).
  The estimates are added to its columns. If it is `NULL` (default),
  they are added to the time of the observations.

## Value

[`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns a
tibble with one row per parameter: the standard error of the noise
(`std.error`), and the standard error, phase in radians and amplitude of
each seasonal cycle. The columns are `term`, `mean`, `lower` and
`upper`. The mean and interval of the phase are calculated with
[`ci_phase()`](https://agbarnett.github.io/season/reference/ci_phase.md),
as the phase is circular.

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
level given to
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)),
`.trend`, `.season` (sum of the seasonal cycles) and `.resid`.

## See also

[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
[`summary.nsCosinor()`](https://agbarnett.github.io/season/reference/summary.nsCosinor.md)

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
#> 1 std.error   115.    102.     131.   
#> 2 std.season1   0.141   0.101    0.208
#> 3 phase1        0.174   0.0910   0.305
#> 4 amplitude1  206.    176.     231.   
glance(res)
#> # A tibble: 1 × 5
#>    nobs n.cycles n.samples min.ess sigma
#>   <int>    <int>     <int>   <dbl> <dbl>
#> 1   168        1        40    2.58  115.
augment(res)
#> # A tibble: 168 × 7
#>     time .fitted .lower .upper .trend .season .resid
#>    <dbl>   <dbl>  <dbl>  <dbl>  <dbl>   <dbl>  <dbl>
#>  1 1987    1572.  1501.  1632.  1431.   141.   226. 
#>  2 1987.   1592.  1516.  1653.  1431.   162.  -113. 
#>  3 1987.   1564.  1467.  1625.  1430.   134.   -23.1
#>  4 1987.   1495.  1410.  1562.  1429.    65.1  -19.4
#>  5 1987.   1404.  1334.  1464.  1429.   -24.9   16.8
#>  6 1987.   1315.  1229.  1378.  1428.  -113.    19.8
#>  7 1988.   1257.  1170.  1329.  1428.  -171.    64.0
#>  8 1988.   1244.  1152.  1311.  1427.  -183.    57.1
#>  9 1988.   1282.  1208.  1353.  1426.  -144.    16.6
#> 10 1988.   1365.  1284.  1442.  1425.   -60.8   42.4
#> # ℹ 158 more rows
augment(res, data = CVD)
#> # A tibble: 168 × 14
#>     year month yrmon   cvd  tmpd    pop ndaysmonth   adj .fitted .lower .upper
#>    <dbl> <dbl> <dbl> <dbl> <dbl>  <dbl>      <dbl> <dbl>   <dbl>  <dbl>  <dbl>
#>  1  1987     1 1987   1831  54.8 429474         31 1798.   1572.  1501.  1632.
#>  2  1987     2 1987.  1361  58.0 429474         28 1479.   1592.  1516.  1653.
#>  3  1987     3 1987.  1569  59.0 429474         31 1541.   1564.  1467.  1625.
#>  4  1987     4 1987.  1454  64.0 429474         30 1475.   1495.  1410.  1562.
#>  5  1987     5 1987.  1447  65.1 429474         31 1421.   1404.  1334.  1464.
#>  6  1987     6 1987.  1316  66.2 429474         30 1335.   1315.  1229.  1378.
#>  7  1987     7 1988.  1345  67.8 429474         31 1321.   1257.  1170.  1329.
#>  8  1987     8 1988.  1325  69.8 429474         31 1301.   1244.  1152.  1311.
#>  9  1987     9 1988.  1280  71.3 429474         30 1299.   1282.  1208.  1353.
#> 10  1987    10 1988.  1433  69.7 429474         31 1407.   1365.  1284.  1442.
#> # ℹ 158 more rows
#> # ℹ 3 more variables: .trend <dbl>, .season <dbl>, .resid <dbl>
```
