# Package index

## Seasonal models

Fit a seasonal pattern to a time series or to event data.

- [`cosinor()`](https://agbarnett.github.io/season/reference/cosinor.md)
  : Cosinor Regression Model for Detecting Seasonality in Yearly Data or
  Circadian Patterns in Hourly Data
- [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
  : Non-stationary Cosinor
- [`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md)
  : Fit a GLM with Month
- [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)
  : Case–crossover Analysis to Control for Seasonality
- [`monthmean()`](https://agbarnett.github.io/season/reference/monthmean.md)
  : Calculate monthly mean or adjusted monthly mean for count data.

## Exploring a time series

Periodogram, third-order moment and test of non-linearity.

- [`peri()`](https://agbarnett.github.io/season/reference/peri.md) :
  Periodogram
- [`third()`](https://agbarnett.github.io/season/reference/third.md) :
  Third-order Moment
- [`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md)
  : Test of Non-linearity of a Time Series
- [`aaft()`](https://agbarnett.github.io/season/reference/aaft.md) :
  Amplitude Adjusted Fourier Transform (AAFT)
- [`seasrescheck()`](https://agbarnett.github.io/season/reference/seasrescheck.md)
  : Seasonal Residual Checks
- [`wtest()`](https://agbarnett.github.io/season/reference/wtest.md) :
  Walter and Elwood's Test of Seasonality

## Plots

### Plots of data

- [`plot_month()`](https://agbarnett.github.io/season/reference/plot_month.md)
  : Plot a response by month (ggplot2)
- [`plot_circle()`](https://agbarnett.github.io/season/reference/plot_circle.md)
  : Circular plot of monthly values (ggplot2)
- [`plot_circular()`](https://agbarnett.github.io/season/reference/plot_circular.md)
  [`plotCircular()`](https://agbarnett.github.io/season/reference/plot_circular.md)
  : Circular Plot Using Segments
- [`sinusoid()`](https://agbarnett.github.io/season/reference/sinusoid.md)
  : Plot a Sinusoid

### Plots of results

Each method returns a ggplot object.

- [`autoplot(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/autoplot.Cosinor.md)
  :

  Plot the fitted sinusoid from a
  [`cosinor()`](https://agbarnett.github.io/season/reference/cosinor.md)
  model

- [`autoplot(`*`<Monthmean>`*`)`](https://agbarnett.github.io/season/reference/autoplot.Monthmean.md)
  :

  Plot the monthly mean estimates from
  [`monthmean()`](https://agbarnett.github.io/season/reference/monthmean.md)

- [`autoplot(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/autoplot.monthglm.md)
  :

  Plot the monthly estimates from
  [`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md)

- [`autoplot(`*`<nonlintest>`*`)`](https://agbarnett.github.io/season/reference/autoplot.nonlintest.md)
  : Plot the region of the third-order moment outside the test limits

- [`autoplot(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/autoplot.nsCosinor.md)
  :

  Plot the trend and seasonal estimates from
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)

- [`autoplot(`*`<peri>`*`)`](https://agbarnett.github.io/season/reference/autoplot.peri.md)
  :

  Plot the periodogram from
  [`peri()`](https://agbarnett.github.io/season/reference/peri.md)

- [`autoplot(`*`<third>`*`)`](https://agbarnett.github.io/season/reference/autoplot.third.md)
  :

  Plot the third-order moment from
  [`third()`](https://agbarnett.github.io/season/reference/third.md)

## Results

### Print and summary methods

- [`print(`*`<Monthmean>`*`)`](https://agbarnett.github.io/season/reference/print.Monthmean.md)
  : Print the Results from Monthmean

- [`print(`*`<casecross>`*`)`](https://agbarnett.github.io/season/reference/print.casecross.md)
  : Print the Results of a Case-Crossover Model

- [`print(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/print.monthglm.md)
  :

  Prints basic results from
  [`monthglm()`](https://agbarnett.github.io/season/reference/monthglm.md)

- [`print(`*`<nonlintest>`*`)`](https://agbarnett.github.io/season/reference/print.nonlintest.md)
  : Print the Results of the Non-linear Test

- [`print(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/print.nsCosinor.md)
  : Print the Results of a Non-stationary Cosinor

- [`print(`*`<summary.monthglm>`*`)`](https://agbarnett.github.io/season/reference/print.summary.monthglm.md)
  : Printing a summary of a month.glm

- [`print(`*`<summary.nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/print.summary.nscosinor.md)
  :

  Print a summary of an
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
  object

- [`summary(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/summary.Cosinor.md)
  [`print(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/summary.Cosinor.md)
  [`print(`*`<summary.Cosinor>`*`)`](https://agbarnett.github.io/season/reference/summary.Cosinor.md)
  : Print and summary methods for a Cosinor

- [`summary(`*`<casecross>`*`)`](https://agbarnett.github.io/season/reference/summary.casecross.md)
  [`print(`*`<summary.casecross>`*`)`](https://agbarnett.github.io/season/reference/summary.casecross.md)
  : Summary of the Results of a Case-crossover Model

- [`summary(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/summary.monthglm.md)
  : Summary for a Monthglm

- [`summary(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/summary.nsCosinor.md)
  : Summary for a Non-stationary Cosinor

### Tidiers

Methods for the generics of the broom package.

- [`augment(`*`<casecross>`*`)`](https://agbarnett.github.io/season/reference/augment.casecross.md)
  : Augment
- [`glance(`*`<casecross>`*`)`](https://agbarnett.github.io/season/reference/glance.casecross.md)
  : Construct a single row summary "glance" of a model, fit, or other
  object
- [`tidy(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  [`glance(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  [`augment(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  [`tidy(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  [`glance(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  [`augment(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/glm_tidiers.md)
  : Tidy a cosinor or monthly model
- [`tidy(`*`<nonlintest>`*`)`](https://agbarnett.github.io/season/reference/nonlintest_tidiers.md)
  [`glance(`*`<nonlintest>`*`)`](https://agbarnett.github.io/season/reference/nonlintest_tidiers.md)
  : Tidy a test of non-linearity
- [`tidy(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/nscosinor_tidiers.md)
  [`glance(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/nscosinor_tidiers.md)
  [`augment(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/nscosinor_tidiers.md)
  : Tidy a non-stationary cosinor
- [`tidy(`*`<casecross>`*`)`](https://agbarnett.github.io/season/reference/tidy.casecross.md)
  : Tidy a casecross object

## Helper functions

- [`yrfraction()`](https://agbarnett.github.io/season/reference/yrfraction.md)
  : Fraction of the Year
- [`invyrfraction()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
  [`invyrfraction_chr()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
  [`invyrfraction_num()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
  : Inverts a fraction of the year or hour to a useful time scale.
- [`phasecalc()`](https://agbarnett.github.io/season/reference/phasecalc.md)
  : Phase from Cosinor Estimates
- [`ci_phase()`](https://agbarnett.github.io/season/reference/ci_phase.md)
  [`ciPhase()`](https://agbarnett.github.io/season/reference/ci_phase.md)
  : Mean and Confidence Interval for Circular Phase
- [`create_adj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  [`createAdj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  : Creates an Adjacency Matrix

## Data sets

- [`AFL`](https://agbarnett.github.io/season/reference/AFL.md) :
  Australian Football League (AFL) Players' Birthdays for the 2009
  Season
- [`CVD`](https://agbarnett.github.io/season/reference/CVD.md) :
  Cardiovascular Deaths in Los Angeles, 1987–2000
- [`CVDdaily`](https://agbarnett.github.io/season/reference/CVDdaily.md)
  : Daily Cardiovascular Deaths in Los Angeles, 1987–2000
- [`exercise`](https://agbarnett.github.io/season/reference/exercise.md)
  : Exercise Data from Queensland, 2005–2007
- [`indoor`](https://agbarnett.github.io/season/reference/indoor.md) :
  Indoor Temperature Data
- [`schz`](https://agbarnett.github.io/season/reference/schz.md) :
  Schizophrenia Births in Australia, 1930–1971
- [`stillbirth`](https://agbarnett.github.io/season/reference/stillbirth.md)
  : Stillbirths in Queensland, 1998–2000

## Deprecated plot functions

Use
[`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html),
[`plot_month()`](https://agbarnett.github.io/season/reference/plot_month.md)
and
[`plot_circle()`](https://agbarnett.github.io/season/reference/plot_circle.md)
instead.

- [`plot(`*`<Cosinor>`*`)`](https://agbarnett.github.io/season/reference/plot.Cosinor.md)
  **\[deprecated\]** : Plot the Results of a Cosinor
- [`plot(`*`<Monthmean>`*`)`](https://agbarnett.github.io/season/reference/plot.Monthmean.md)
  **\[deprecated\]** : Plot of Monthly Mean Estimates
- [`plot(`*`<monthglm>`*`)`](https://agbarnett.github.io/season/reference/plot.monthglm.md)
  **\[deprecated\]** : Plot of Monthly Estimates
- [`plot(`*`<nonlintest>`*`)`](https://agbarnett.github.io/season/reference/plot.nonlintest.md)
  **\[deprecated\]** : Plot the Results of the Non-linear Test
- [`plot(`*`<nsCosinor>`*`)`](https://agbarnett.github.io/season/reference/plot.nsCosinor.md)
  **\[deprecated\]** : Plot the Results of a Non-stationary Cosinor
- [`plotMonth()`](https://agbarnett.github.io/season/reference/plotMonth.md)
  : Plot Results by Month
- [`plotCircle()`](https://agbarnett.github.io/season/reference/plotCircle.md)
  : Circular Plot
