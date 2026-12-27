# Print the Results of the Non-linear Test

The default print method for a `nonlintest` object produced by
[`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md).

## Usage

``` r
# S3 method for class 'nonlintest'
print(x, ...)
```

## Arguments

- x:

  a `nonlintest` object produced by
  [`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md).

- ...:

  further arguments passed to or from other methods.

## Value

summary of Results of the Non-linear Test.

## See also

[`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md)
[`plot.nonlintest()`](https://agbarnett.github.io/season/reference/plot.nonlintest.md)

## Author

Adrian Barnett <a.barnett@qut.edu.au>

## Examples

``` r
test_res <- nonlintest(data = CVD$cvd, n.lag = 4, n.boot = 1000)
test_res
#> ── Third-order moment outside the test limits ──────────────────────────────────
#> Largest difference is zero
#> Largest negative difference: -378219.6
#>   at lags: (2, 2)
#> 
#> ── Bootstrap test of non-linearity ─────────────────────────────────────────────
#> Total area outside the test limits:
#>  observed   obs/SD median-null 95%-null p-value
#>  803916.6 1.496973           0  1113900   0.081
```
