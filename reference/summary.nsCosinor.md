# Summary for a Non-stationary Cosinor

The default summary method for a `nsCosinor` object produced by
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

## Usage

``` r
# S3 method for class 'nsCosinor'
summary(object, ...)
```

## Arguments

- object:

  a `nsCosinor` object produced by
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

- ...:

  further arguments passed to or from other methods.

## Value

a list with the following elements:

- cycles: vector of cycles in units of time, e.g., for a six and twelve
  month pattern `cycles=c(6,12)`.

- niters: total number of MCMC samples.

- burnin: number of MCMC samples discarded as a burn-in.

- tau: vector of smoothing parameters, `tau[1]` for trend, `tau[2]` for
  1st seasonal parameter, `tau[3]` for 2nd seasonal parameter, etc.

- stats: summary statistics (mean and confidence interval) for the
  residual standard deviation, the standard deviation for each seasonal
  cycle, and the amplitude and phase for each cycle.

## Details

The amplitude describes the average height of each seasonal cycle, and
the phase describes the location of the peak. The results for the phase
are given in radians (0 to 2\\\pi\\), they can be transformed to the
time scale using the
[`invyrfraction()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
making sure to first divide by 2\\\pi\\.

The larger the standard deviation for the seasonal cycles, the greater
the non-stationarity. This is because a larger standard deviation means
more change over time.

## See also

[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
[`plot.nsCosinor()`](https://agbarnett.github.io/season/reference/plot.nsCosinor.md)

## Author

Adrian Barnett <a.barnett@qut.edu.au>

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
#>                      mean   lower  upper
#> Residual            114.8   102.3  128.9
#> Season (cycle = 12) 0.102 0.07498 0.1302
#> 
#> ── Amplitude and phase ─────────────────────────────────────────────────────────
#>                                 mean   lower  upper
#> Amplitude (cycle = 12)         205.7   184.7    224
#> Phase in radians (cycle = 12) 0.1748 0.07315 0.2514
autoplot(res12)
```
