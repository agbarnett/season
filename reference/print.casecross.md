# Print the Results of a Case-Crossover Model

The default print method for a
[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)
object produced by
[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md).

## Usage

``` r
# S3 method for class 'casecross'
print(x, ...)
```

## Arguments

- x:

  a
  [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)
  object produced by
  [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md).

- ...:

  optional arguments to [`print()`](https://rdrr.io/r/base/print.html)
  or [`plot()`](https://rdrr.io/r/graphics/plot.default.html) methods.

## Value

printed output of
[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md).

## Details

Uses
[`print.coxph()`](https://rdrr.io/pkg/survival/man/coxph.object.html).

## See also

[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md),
[`summary.casecross()`](https://agbarnett.github.io/season/reference/summary.casecross.md),
[`coxph()`](https://rdrr.io/pkg/survival/man/coxph.html)

## Author

Adrian Barnett <a.barnett@qut.edu.au>

## Examples

``` r
# subset for example
CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
# Effect of ozone on CVD death
model1 <- casecross(
  cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily
)
model1
#> ── Case-crossover model ────────────────────────────────────────────────────────
#> Call:
#> casecross(formula = cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + 
#>     Fri + Sat, data = CVDdaily, stratalength = 28, matchdow = FALSE, 
#>     matchconf = NULL, confrange = 0, stratamonth = FALSE, exclusion = 2, 
#>     usefinalwindow = TRUE, date_col = "date")
#> 
#>             coef exp(coef)  se(coef)      z      p
#> o3mean -0.002883  0.997122  0.001129 -2.553 0.0107
#> tmpd    0.001461  1.001462  0.001981  0.738 0.4607
#> Mon     0.042733  1.043660  0.028943  1.476 0.1398
#> Tue     0.057911  1.059620  0.028773  2.013 0.0441
#> Wed    -0.010008  0.990042  0.029172 -0.343 0.7315
#> Thu    -0.016790  0.983350  0.029456 -0.570 0.5687
#> Fri     0.027248  1.027623  0.029173  0.934 0.3503
#> Sat     0.001856  1.001858  0.028900  0.064 0.9488
#> 
#> Likelihood ratio test=20.37  on 8 df, p=0.009011
#> n= 8815, number of events= 365 
```
