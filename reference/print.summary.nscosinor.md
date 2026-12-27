# Print a summary of an [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md) object

Print a summary of an
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
object

## Usage

``` r
# S3 method for class 'summary.nsCosinor'
print(x, digits = 4, ...)
```

## Arguments

- x:

  a `summary.nsCosinor` object produced by
  [`summary.nsCosinor()`](https://agbarnett.github.io/season/reference/summary.nsCosinor.md).

- digits:

  number of significant digits.

- ...:

  further arguments passed to or from other methods.

## Value

summary - Statistics for non-stationary cosinor based on MCMC chains.

## Examples

``` r
# model to fit an annual pattern to the monthly cardiovascular disease data
f <- c(12)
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
summary(res12)
#> ── Non-stationary cosinor ──────────────────────────────────────────────────────
#> Number of MCMC samples: 40
#> Mean and 95% confidence interval from the MCMC chains
#> 
#> ── Standard deviations ─────────────────────────────────────────────────────────
#>                        mean   lower   upper
#> Residual              115.7   103.5   128.5
#> Season (cycle = 12) 0.07475 0.05496 0.09651
#> 
#> ── Amplitude and phase ─────────────────────────────────────────────────────────
#>                                 mean   lower  upper
#> Amplitude (cycle = 12)         201.2   179.8  223.2
#> Phase in radians (cycle = 12) 0.1823 0.09236 0.2975
```
