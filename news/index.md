# Changelog

## season 1.1.0

### Bug fix

- Fixed
  [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
  estimates which were one time-lag out.
- [`monthmean()`](https://agbarnett.github.io/season/reference/monthmean.md)
  adjusts each month by its length in the year of the observation. It
  used the month lengths of the first year for all years, so the
  adjusted mean of February was wrong for data with leap years.

### New features

- New names in snake_case:
  [`ci_phase()`](https://agbarnett.github.io/season/reference/ci_phase.md),
  [`create_adj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  and
  [`plot_circular()`](https://agbarnett.github.io/season/reference/plot_circular.md)
  ([\#31](https://github.com/agbarnett/season/issues/31)).
- All examples now run.
- Broom tidiers added to all models.
- [`nscosinor()`](https://agbarnett.github.io/season/reference/nscosinor.md)
  and
  [`nonlintest()`](https://agbarnett.github.io/season/reference/nonlintest.md)
  run faster.

### Deprecations

- [`ciPhase()`](https://agbarnett.github.io/season/reference/ci_phase.md),
  [`createAdj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  and
  [`plotCircular()`](https://agbarnett.github.io/season/reference/plot_circular.md)
  are deprecated in favour of
  [`ci_phase()`](https://agbarnett.github.io/season/reference/ci_phase.md),
  [`create_adj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  and
  [`plot_circular()`](https://agbarnett.github.io/season/reference/plot_circular.md)
  ([\#31](https://github.com/agbarnett/season/issues/31)). The `suffix`
  argument of
  [`createAdj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  had no effect, so
  [`create_adj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  does not have it.

## season 1.0.0

CRAN release: 2026-11-29

- Added a `NEWS.md` file to track changes to the package.

### New features

- New vignette, “Modelling monthly data”, which demonstrates how to use
  [`createAdj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  with the [nimble](https://r-nimble.org) R package.
- [`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html)
  (the ggplot version of base R’s `plot` method) methods added for
  `peri`, `third`, `Cosinor`, `monthglm`, `Monthmean`, `nsCosinor`, and
  `nonlintest` classes. Each returns a ggplot object that can be
  extended with `+ theme_bw()`, `+ labs()`, etc.
  ([\#42](https://github.com/agbarnett/season/issues/42),
  [\#33](https://github.com/agbarnett/season/issues/33)).
- New
  [`plot_circle()`](https://agbarnett.github.io/season/reference/plot_circle.md)
  and
  [`plot_month()`](https://agbarnett.github.io/season/reference/plot_month.md)
  functions return ggplot objects
  ([\#42](https://github.com/agbarnett/season/issues/42)).
- added broom tidiers:
  [`tidy()`](https://generics.r-lib.org/reference/tidy.html),
  [`augment()`](https://generics.r-lib.org/reference/augment.html), and
  [`glance()`](https://generics.r-lib.org/reference/glance.html)
  ([\#39](https://github.com/agbarnett/season/issues/39))
- Made
  [`ciPhase()`](https://agbarnett.github.io/season/reference/ci_phase.md)
  return data.frame rather than list()
  ([\#43](https://github.com/agbarnett/season/issues/43))
- Made
  [`invyrfraction_chr()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
  and
  [`invyrfraction_num()`](https://agbarnett.github.io/season/reference/invyrfraction.md)
  to avoid specifying `text = TRUE/FALSE`, and make function use more
  explicit, ([\#43](https://github.com/agbarnett/season/issues/43))
- Made [`peri()`](https://agbarnett.github.io/season/reference/peri.md)
  return a list with columns peri, freq_radians (formerly `f`) and
  freq_cycles
- made
  [`sinusoid()`](https://agbarnett.github.io/season/reference/sinusoid.md)
  return a tibble(), and made an autoplot method
- removed cat() print in
  [`wtest()`](https://agbarnett.github.io/season/reference/wtest.md) and
  return a `tibble` not a [`list()`](https://rdrr.io/r/base/list.html)
- For `nscosinor`, now optionally specify year and month column name, so
  you don’t need to have columns specifically named “year” or “month” -
  they could be “yr”, or “mn” even.
  [\#44](https://github.com/agbarnett/season/issues/44)
- For `casecross`, now optionally specify date column name, so you don’t
  need to have columns specifically named “date”.
  [\#44](https://github.com/agbarnett/season/issues/44)

### Deprecations

- The `plot` argument of
  [`peri()`](https://agbarnett.github.io/season/reference/peri.md) and
  [`third()`](https://agbarnett.github.io/season/reference/third.md) is
  soft-deprecated. These functions now always return a classed object
  (`"peri"`, `"third"`); use
  [`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html)
  to draw the plot. Passing `plot = FALSE` is also deprecated — just
  drop the argument
  ([\#33](https://github.com/agbarnett/season/issues/33)).
- [`plot.Cosinor()`](https://agbarnett.github.io/season/reference/plot.Cosinor.md),
  [`plot.monthglm()`](https://agbarnett.github.io/season/reference/plot.monthglm.md),
  [`plot.Monthmean()`](https://agbarnett.github.io/season/reference/plot.Monthmean.md),
  [`plot.nsCosinor()`](https://agbarnett.github.io/season/reference/plot.nsCosinor.md),
  and
  [`plot.nonlintest()`](https://agbarnett.github.io/season/reference/plot.nonlintest.md)
  are soft-deprecated in favour of
  [`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html)
  methods. The base R / ggplot output of the deprecated
  [`plot()`](https://rdrr.io/r/graphics/plot.default.html) methods is
  unchanged — only the recommended path has moved.
- The `plot` argument of
  [`plot.nonlintest()`](https://agbarnett.github.io/season/reference/plot.nonlintest.md)
  is soft-deprecated.
- [`plotCircle()`](https://agbarnett.github.io/season/reference/plotCircle.md)
  and
  [`plotMonth()`](https://agbarnett.github.io/season/reference/plotMonth.md)
  are soft-deprecated in favour of new ggplot-returning
  [`plot_circle()`](https://agbarnett.github.io/season/reference/plot_circle.md)
  and
  [`plot_month()`](https://agbarnett.github.io/season/reference/plot_month.md).
  The deprecated functions continue to produce their existing output
  until removal.

All deprecated paths emit a one-time warning per session pointing at the
replacement.

### Breaking change

- [`monthmean()`](https://agbarnett.github.io/season/reference/monthmean.md)
  argument, `adjmonth` must be one of “none” (default), “thirty”, or
  “average”, rather than: FALSE, “thirty”, or “average”.
- [`createAdj()`](https://agbarnett.github.io/season/reference/create_adj.md)
  argument, `filepath` has been removed, as it is no longer required.
- [`casecross()`](https://agbarnett.github.io/season/reference/casecross.md)
  argument, `usefinalwindow` now defaults to TRUE, not FALSE.
