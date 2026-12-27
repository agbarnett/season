# Print the Results of a Non-stationary Cosinor

The default print method for a `nsCosinor` object produced by
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

## Usage

``` r
# S3 method for class 'nsCosinor'
print(x, ...)
```

## Arguments

- x:

  a `nsCosinor` object produced by
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

- ...:

  further arguments passed to or from other methods.

## Value

Prints out the model call, number of MCMC samples, sample size and
residual summary statistics.

## Details

Prints out the model call, number of MCMC samples, sample size and
residual summary statistics.

## See also

[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
[`summary.nsCosinor()`](https://agbarnett.github.io/season/reference/summary.nsCosinor.md)

## Author

Adrian Barnett <a.barnett@qut.edu.au>

## Examples

``` r
# model to fit an annual pattern to the monthly cardiovascular disease data
f <- 12
tau <- c(10,50)
# few iterations to keep the example fast, use several thousand in an analysis
res12 <- nscosinor(
  data = CVD,
  response = 'adj',
  cycles = f,
  niters = 60,
  burnin = 20,
  tau = tau
)
res12
#> ── Non-stationary cosinor ──────────────────────────────────────────────────────
#> Call:
#> nscosinor(data = CVD, response = "adj", cycles = f, niters = 60, 
#>     burnin = 20, tau = c(10, 50), lambda = 1/12, div = 50, monthly = TRUE, 
#>     alpha = 0.05, year_col = "year", month_col = "month")
#> 
#> Number of MCMC samples: 40
#> Length of time series: 168
#> 
#> ── Residuals ───────────────────────────────────────────────────────────────────
#>     Min.  1st Qu.   Median     Mean  3rd Qu.     Max. 
#> -186.629  -63.530   -7.223    6.906   50.840  454.471 
summary(res12)
#> ── Non-stationary cosinor ──────────────────────────────────────────────────────
#> Number of MCMC samples: 40
#> Mean and 95% confidence interval from the MCMC chains
#> 
#> ── Standard deviations ─────────────────────────────────────────────────────────
#>                        mean   lower  upper
#> Residual              112.8   102.8  122.6
#> Season (cycle = 12) 0.07649 0.05162 0.1076
#> 
#> ── Amplitude and phase ─────────────────────────────────────────────────────────
#>                                mean   lower upper
#> Amplitude (cycle = 12)        198.7   181.7 213.9
#> Phase in radians (cycle = 12) 0.187 0.06348 0.302
```
