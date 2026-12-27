# Tidy a test of non-linearity

[`tidy()`](https://generics.r-lib.org/reference/tidy.html) and
[`glance()`](https://generics.r-lib.org/reference/glance.html) methods
for objects produced by
[`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md).
Both return the same tibble, as the broom methods for other tests do.

## Usage

``` r
# S3 method for class 'nonlintest'
tidy(x, ...)

# S3 method for class 'nonlintest'
glance(x, ...)
```

## Arguments

- x:

  a `nonlintest` object produced by
  [`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md).

- ...:

  not used, for compatibility with the generic functions.

## Value

a tibble with one row and the columns:

- `statistic`: total area of the third-order moment outside the test
  limits.

- `std.statistic`: `statistic` divided by its standard deviation.

- `null.median`, `null.upper`: median and upper limit of the area for a
  linear series.

- `p.value`: bootstrap p-value.

## See also

[`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md)

## Examples

``` r
test_res <- nonlintest(data = CVD$cvd, n.lag = 4, n.boot = 50)
tidy(test_res)
#> # A tibble: 1 × 5
#>   statistic std.statistic null.median null.upper p.value
#>       <dbl>         <dbl>       <dbl>      <dbl>   <dbl>
#> 1   542560.         0.607     333662.   2653831.    0.32
```
