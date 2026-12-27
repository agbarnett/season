# cosinor returns the documented Cosinor structure

    Code
      names(res_monthly)
    Output
      [1] "call"          "glm"           "fitted.plus"   "fitted.values"
      [5] "residuals"     "date"          "type"         

---

    Code
      res_monthly
    Output
      -- Cosinor ---------------------------------------------------------------------
      
      Call:  cosinor(formula = cvd ~ 1, date = "month", data = CVD, family = poisson(), 
          type = "monthly", offsetmonth = TRUE, cycles = 1, alpha = 0.05, 
          text = TRUE, rescheck = FALSE, offsetpop = NULL, link = "log")
      
      Coefficients:
      (Intercept)         cosw         sinw  
          7.21933      0.15552      0.02237  
      
      Degrees of Freedom: 167 Total (i.e. Null);  165 Residual
      Null Deviance:	    4330 
      Residual Deviance: 1496 	AIC: 3023

# Replicate results on page 77

    Code
      names(m_daily)
    Output
      [1] "call"          "glm"           "fitted.plus"   "fitted.values"
      [5] "residuals"     "date"          "type"         

---

    Code
      summary(m_daily)
    Output
      -- Cosinor test ----------------------------------------------------------------
      Number of observations: 5114
      Amplitude: 7.14
      Phase: Month = January , day = 23
      Low point: Month = July , day = 25
      Significant seasonality based on adjusted significance level of 0.025: TRUE
      
      -- Regression coefficients -----------------------------------------------------
                  Estimate Std. Error t value  Pr(>|t|)    
      (Intercept) 45.11048    0.11446 394.108 < 2.2e-16 ***
      cosw         6.61720    0.16187  40.879 < 2.2e-16 ***
      sinw         2.68457    0.16187  16.584 < 2.2e-16 ***
      ---
      Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

# cosinor errors when offsetmonth is not logical

    Code
      cosinor(cvd ~ 1, date = "month", data = CVD, type = "monthly", family = poisson(),
      offsetmonth = "yes")
    Condition
      Error in `cosinor()`:
      ! `offsetmonth` must be <logical>.
      i We see class <character>.

# cosinor errors when type is not daily/weekly/monthly/hourly

    Code
      cosinor(cvd ~ 1, date = "month", data = CVD, type = "yearly", family = poisson())
    Condition
      Error in `cosinor()`:
      ! `type` must be one of "daily", "weekly", "monthly", or "hourly", not "yearly".
      i Did you mean "weekly"?

# cosinor requires POSIXct dates when type='hourly'

    Code
      cosinor(y ~ 1, date = "date", data = bad, type = "hourly")
    Condition
      Error in `cosinor()`:
      ! `data[[date]]` must be of class <POSIXct> when `type = "hourly"`.

# cosinor requires Date when type='daily'

    Code
      cosinor(y ~ 1, date = "date", data = bad, type = "daily")
    Condition
      Error in `cosinor()`:
      ! `data[[date]]` must be of class <Date> when `type = "daily"`.

# cosinor errors when alpha is outside (0, 1)

    Code
      cosinor(cvd ~ 1, date = "month", data = CVD, type = "monthly", family = poisson(),
      alpha = 0)
    Condition
      Error in `cosinor()`:
      ! `alpha` must be between 0 and 1.
      i We see a range of 0 to 0.

---

    Code
      cosinor(cvd ~ 1, date = "month", data = CVD, type = "monthly", family = poisson(),
      alpha = 1.5)
    Condition
      Error in `cosinor()`:
      ! `alpha` must be between 0 and 1.
      i We see a range of 1.5 to 1.5.

# cosinor refuses offsetmonth=TRUE for hourly data

    Code
      cosinor(bedroom ~ 1, date = "datetime", data = indoor, type = "hourly",
      offsetmonth = TRUE)
    Condition
      Error in `cosinor()`:
      ! Cannot use `offsetmonth = TRUE` with `type = "hourly"`.

# cosinor() requires a date for daily data

    Code
      cosinor(cvd ~ 1, date = "date", data = dat)
    Condition
      Error in `cosinor()`:
      ! `data[[date]]` must be of class <Date> when `type = "daily"`.

