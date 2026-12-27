# Summary of the Results of a Case-crossover Model

The default summary method for an object produced by
[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md).
Shows the number of control days, the average number of control days per
case days, and the parameter estimates.

## Usage

``` r
# S3 method for class 'casecross'
summary(object, ...)

# S3 method for class 'summary.casecross'
print(x, ...)
```

## Arguments

- object:

  a
  [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)
  object produced by
  [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md).

- ...:

  further arguments passed to or from other methods.

- x:

  a `summary.casecross` object produced by `summary.casecross()`.

## Value

`summary.casecross()` returns a list with the following elements:

- `stratalength`: length of the strata in days.

- `stratamonth`: strata are calendar months (TRUE/FALSE).

- `matchdow`: matched on day of the week (TRUE/FALSE).

- `matchconf`: name of the matched confounder, or `NULL`.

- `confrange`: range of the confounder within which case and control
  days are matched.

- `n_cases`: total number of cases.

- `n_case_days`: number of case days with available control days.

- `n_control_days`: average number of control days per case day.

- `ctable`: table of regression coefficients.

`print.summary.casecross()` returns `x` invisibly.

## See also

[`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)

## Author

Adrian Barnett <a.barnett@qut.edu.au>

## Examples

``` r
# cardiovascular disease data
# subset for example
CVDdaily <- subset(CVDdaily, date <= as.Date('1987-12-31'))
# Effect of ozone on CVD death
model1 <- casecross(
  cvd ~ o3mean + tmpd + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily
)
summary(model1)
#> ── Time-stratified case-crossover ──────────────────────────────────────────────
#> Stratum length: 28 days
#> Total number of cases: 17502
#> Number of case days with available control days: 364
#> Average number of control days per case day: 23.2
#> 
#> ── Parameter estimates ─────────────────────────────────────────────────────────
#>              coef  exp(coef)   se(coef)       z Pr(>|z|)  
#> o3mean -0.0028826  0.9971215  0.0011290 -2.5533  0.01067 *
#> tmpd    0.0014614  1.0014625  0.0019810  0.7377  0.46070  
#> Mon     0.0427334  1.0436596  0.0289428  1.4765  0.13982  
#> Tue     0.0579107  1.0596204  0.0287727  2.0127  0.04415 *
#> Wed    -0.0100080  0.9900419  0.0291719 -0.3431  0.73155  
#> Thu    -0.0167903  0.9833499  0.0294559 -0.5700  0.56867  
#> Fri     0.0272480  1.0276226  0.0291732  0.9340  0.35030  
#> Sat     0.0018558  1.0018576  0.0289001  0.0642  0.94880  
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
# match on day of the week
model2 <- casecross(cvd ~ o3mean + tmpd, matchdow = TRUE, data = CVDdaily)
summary(model2)
#> ── Time-stratified case-crossover ──────────────────────────────────────────────
#> Stratum length: 28 days
#> Matched on day of the week
#> Total number of cases: 17502
#> Number of case days with available control days: 364
#> Average number of control days per case day: 3
#> 
#> ── Parameter estimates ─────────────────────────────────────────────────────────
#>               coef   exp(coef)    se(coef)       z Pr(>|z|)   
#> o3mean -0.00307526  0.99692947  0.00118854 -2.5874  0.00967 **
#> tmpd   -0.00040951  0.99959057  0.00213174 -0.1921  0.84766   
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
# match on temperature to within a degree
model3 <- casecross(
  cvd ~ o3mean + Mon + Tue + Wed + Thu + Fri + Sat,
  data = CVDdaily,
  matchconf = 'tmpd',
  confrange = 1
)
summary(model3)
#> ── Time-stratified case-crossover ──────────────────────────────────────────────
#> Stratum length: 28 days
#> Matched on tmpd plus/minus 1
#> Total number of cases: 15180
#> Number of case days with available control days: 318
#> Average number of control days per case day: 4.9
#> 
#> ── Parameter estimates ─────────────────────────────────────────────────────────
#>              coef  exp(coef)   se(coef)       z  Pr(>|z|)    
#> o3mean -0.0032386  0.9967667  0.0013184 -2.4565  0.014031 *  
#> Mon     0.1820582  1.1996840  0.0357782  5.0885 3.609e-07 ***
#> Tue     0.1441810  1.1550932  0.0356327  4.0463 5.203e-05 ***
#> Wed     0.0994435  1.1045560  0.0355492  2.7973  0.005152 ** 
#> Thu     0.0885182  1.0925542  0.0345948  2.5587  0.010506 *  
#> Fri     0.1081073  1.1141673  0.0343732  3.1451  0.001660 ** 
#> Sat     0.0236601  1.0239422  0.0352515  0.6712  0.502107    
#> ---
#> Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1
```
