# Tidy a cosinor or monthly model

[`tidy()`](https://generics.r-lib.org/reference/tidy.html),
[`glance()`](https://generics.r-lib.org/reference/glance.html) and
[`augment()`](https://generics.r-lib.org/reference/augment.html) methods
for objects produced by
[`cosinor()`](https://agbarnett.github.io/season/reference/cosinor.md)
and
[`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md).
They use the broom methods for the underlying
[`glm()`](https://rdrr.io/r/stats/glm.html) model.

## Usage

``` r
# S3 method for class 'Cosinor'
tidy(x, ...)

# S3 method for class 'Cosinor'
glance(x, ...)

# S3 method for class 'Cosinor'
augment(x, ...)

# S3 method for class 'monthglm'
tidy(x, ...)

# S3 method for class 'monthglm'
glance(x, ...)

# S3 method for class 'monthglm'
augment(x, ...)
```

## Arguments

- x:

  a `Cosinor` object produced by
  [`cosinor()`](https://agbarnett.github.io/season/reference/cosinor.md),
  or a `monthglm` object produced by
  [`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md).

- ...:

  further arguments passed to
  [`broom::tidy.glm()`](https://broom.tidymodels.org/reference/tidy.glm.html),
  [`broom::glance.glm()`](https://broom.tidymodels.org/reference/glance.glm.html)
  or
  [`broom::augment.glm()`](https://broom.tidymodels.org/reference/augment.glm.html),
  such as `conf.int` or `exponentiate`.

## Value

[`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns a
tibble with one row per regression coefficient,
[`glance()`](https://generics.r-lib.org/reference/glance.html) a tibble
with one row of model statistics, and
[`augment()`](https://generics.r-lib.org/reference/augment.html) a
tibble with one row per observation.

## See also

[`cosinor()`](https://agbarnett.github.io/season/reference/cosinor.md)
[`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md)

## Examples

``` r
res <- cosinor(
  cvd ~ 1,
  date = "month",
  data = CVD,
  type = "monthly",
  family = poisson(),
  offsetmonth = TRUE
)
tidy(res)
#> # A tibble: 3 × 5
#>   term        estimate std.error statistic  p.value
#>   <chr>          <dbl>     <dbl>     <dbl>    <dbl>
#> 1 (Intercept)   7.22     0.00209   3449.   0       
#> 2 cosw          0.156    0.00296     52.6  0       
#> 3 sinw          0.0224   0.00295      7.59 3.28e-14
glance(res)
#> # A tibble: 1 × 8
#>   null.deviance df.null logLik   AIC   BIC deviance df.residual  nobs
#>           <dbl>   <int>  <dbl> <dbl> <dbl>    <dbl>       <int> <int>
#> 1         4330.     167 -1509. 3023. 3033.    1496.         165   168
augment(res)
#> # A tibble: 168 × 10
#>      cvd      cosw      sinw `(offset)` .fitted .resid   .hat .sigma .cooksd
#>    <dbl>     <dbl>     <dbl>      <dbl>   <dbl>  <dbl>  <dbl>  <dbl>   <dbl>
#>  1  1831  1   e+ 0  0            0.0183    7.39  5.01  0.0192   3.03 0.174  
#>  2  1361  8.66e- 1  5   e- 1    -0.0835    7.28 -2.45  0.0174   3.05 0.0354 
#>  3  1569  5   e- 1  8.66e- 1     0.0183    7.33  0.924 0.0190   3.06 0.00565
#>  4  1454  6.12e-17  1   e+ 0    -0.0145    7.23  2.07  0.0178   3.05 0.0269 
#>  5  1447 -5   e- 1  8.66e- 1     0.0183    7.18  3.67  0.0178   3.04 0.0855 
#>  6  1316 -8.66e- 1  5   e- 1    -0.0145    7.08  3.60  0.0168   3.04 0.0778 
#>  7  1345 -1   e+ 0  1.22e-16     0.0183    7.08  4.39  0.0171   3.04 0.119  
#>  8  1325 -8.66e- 1 -5   e- 1     0.0183    7.09  3.49  0.0172   3.04 0.0748 
#>  9  1280 -5.00e- 1 -8.66e- 1    -0.0145    7.11  1.66  0.0170   3.05 0.0165 
#> 10  1433 -1.84e-16 -1   e+ 0     0.0183    7.22  1.96  0.0180   3.05 0.0243 
#> # ℹ 158 more rows
#> # ℹ 1 more variable: .std.resid <dbl>

mmodel <- monthglm(cvd ~ 1, data = CVD, family = poisson())
# rate ratios
tidy(mmodel, exponentiate = TRUE, conf.int = TRUE)
#> # A tibble: 12 × 7
#>    term        estimate std.error statistic   p.value conf.low conf.high
#>    <chr>          <dbl>     <dbl>     <dbl>     <dbl>    <dbl>     <dbl>
#>  1 (Intercept) 1761.      0.00637   1173.   0         1739.     1783.   
#>  2 monthsFeb      0.821   0.00948    -20.8  1.11e- 95    0.806     0.837
#>  3 monthsMar      0.825   0.00947    -20.3  8.28e- 92    0.810     0.840
#>  4 monthsApr      0.761   0.00969    -28.2  3.26e-175    0.746     0.775
#>  5 monthsMay      0.743   0.00975    -30.4  2.01e-203    0.729     0.757
#>  6 monthsJun      0.694   0.00995    -36.7  2.24e-295    0.680     0.707
#>  7 monthsJul      0.700   0.00992    -35.9  1.73e-282    0.687     0.714
#>  8 monthsAug      0.704   0.00991    -35.5  2.32e-275    0.690     0.718
#>  9 monthsSep      0.681   0.0100     -38.4  2.96e-323    0.667     0.694
#> 10 monthsOct      0.737   0.00978    -31.3  1.46e-214    0.723     0.751
#> 11 monthsNov      0.764   0.00968    -27.8  2.86e-170    0.750     0.779
#> 12 monthsDec      0.929   0.00918     -8.07 7.05e- 16    0.912     0.945
```
