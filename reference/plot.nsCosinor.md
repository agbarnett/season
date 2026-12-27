# Plot the Results of a Non-stationary Cosinor

**\[deprecated\]** Soft-deprecated in favour of
[`autoplot.nsCosinor()`](https://agbarnett.github.io/season/reference/autoplot.nsCosinor.md),
which is the same ggplot — just nudges the recommended idiom so users
can `+ theme_bw()` etc.

## Usage

``` r
# S3 method for class 'nsCosinor'
plot(x, ...)
```

## Arguments

- x:

  a `nsCosinor` object produced by
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md).

- ...:

  further arguments passed to or from other methods.

## Value

a plot of class `ggplot`.

## Details

The code produces the season(s) and trend estimates.

## See also

[`autoplot.nsCosinor()`](https://agbarnett.github.io/season/reference/autoplot.nsCosinor.md),
[`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)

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
# Recommended:
autoplot(res12)

# Still works, but deprecated:
plot(res12)
#> Warning: `plot.nsCosinor()` was deprecated in season 0.3.17.
#> Use `autoplot()` for a ggplot object you can extend:
#> ℹ  autoplot(x) + ggplot2::theme_minimal()
```
