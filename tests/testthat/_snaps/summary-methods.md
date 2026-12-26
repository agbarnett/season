# summary.Cosinor builds the documented summary.Cosinor object

    Code
      s
    Output
      -- Cosinor test ----------------------------------------------------------------
      Number of observations: 168
      Amplitude: 232.34 (absolute scale)
      Phase: Month = 1.3
      Low point: Month = 7.3
      Significant seasonality based on adjusted significance level of 0.025: TRUE
      
      -- Regression coefficients -----------------------------------------------------
                   Estimate Std. Error   z value  Pr(>|z|)    
      (Intercept) 7.2193318  0.0020934 3448.5570 < 2.2e-16 ***
      cosw        0.1555237  0.0029560   52.6129 < 2.2e-16 ***
      sinw        0.0223730  0.0029490    7.5866 3.284e-14 ***
      ---
      Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

# summary.Cosinor errors on non-Cosinor input

    Code
      summary.Cosinor(list(a = 1))
    Condition
      Error in `summary.Cosinor()`:
      ! `object` must be of class <Cosinor>.
      i We see class <list>.

# summary.monthglm builds the documented summary.monthglm object

    Code
      round(s$month.ests, 4)
    Output
                  mean  lower  upper   zvalue pvalue
      monthsFeb 0.9001 0.8836 0.9170 -11.0934      0
      monthsMar 0.8249 0.8097 0.8403 -20.3216      0
      monthsApr 0.7861 0.7713 0.8012 -24.8366      0
      monthsMay 0.7432 0.7291 0.7575 -30.4330      0
      monthsJun 0.7170 0.7031 0.7311 -33.4371      0
      monthsJul 0.7002 0.6867 0.7139 -35.9158      0
      monthsAug 0.7037 0.6902 0.7175 -35.4564      0
      monthsSep 0.7033 0.6897 0.7173 -35.1644      0
      monthsOct 0.7366 0.7226 0.7508 -31.2636      0
      monthsNov 0.7895 0.7746 0.8046 -24.4267      0
      monthsDec 0.9286 0.9121 0.9455  -8.0697      0

# summary.monthglm errors on non-monthglm input

    Code
      summary.monthglm(list(a = 1))
    Condition
      Error in `summary.monthglm()`:
      ! `object` must be of class <monthglm>.
      i We see class <list>.

# summary.nsCosinor errors on non-nsCosinor input

    Code
      summary.nsCosinor(list(a = 1))
    Condition
      Error in `summary.nsCosinor()`:
      ! `object` must be of class <nsCosinor>.
      i We see class <list>.

# summary.casecross prints a structured report

    Code
      summary(m)
    Output
      -- Time-stratified case-crossover ----------------------------------------------
      Stratum length: 28 days
      Total number of cases: 17502
      Number of case days with available control days: 364
      Average number of control days per case day: 23.2
      
      -- Parameter estimates ---------------------------------------------------------
                   coef  exp(coef)   se(coef)       z Pr(>|z|)  
      o3mean -0.0028826  0.9971215  0.0011290 -2.5533  0.01067 *
      tmpd    0.0014614  1.0014625  0.0019810  0.7377  0.46070  
      Mon     0.0427334  1.0436596  0.0289428  1.4765  0.13982  
      Tue     0.0579107  1.0596204  0.0287727  2.0127  0.04415 *
      Wed    -0.0100080  0.9900419  0.0291719 -0.3431  0.73155  
      Thu    -0.0167903  0.9833499  0.0294559 -0.5700  0.56867  
      Fri     0.0272480  1.0276226  0.0291732  0.9340  0.35030  
      Sat     0.0018558  1.0018576  0.0289001  0.0642  0.94880  
      ---
      Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

# summary.casecross errors on non-casecross input

    Code
      summary.casecross(list(a = 1))
    Condition
      Error in `summary.casecross()`:
      ! `object` must be of class <casecross>.
      i We see class <list>.

