## usethis namespace: start
## usethis namespace: end

## mockable bindings: start
## mockable bindings: end
NULL

#' @importFrom ggplot2 autoplot
#' @export
ggplot2::autoplot

#' season: Tools for Uncovering and Estimating Seasonal Patterns.
#'
#' The package contains graphical methods for displaying seasonal data and
#' regression models for detecting and estimating seasonal patterns.
#'
#' The regression models can be applied to normal, Poisson or binomial
#' dependent data distributions. Tools are available for both time series data
#' (equally spaced in time) and survey data (unequally spaced in time).
#'
#' Sinusoidal (parametric) seasonal patterns are available
#' ([cosinor()], [nscosinor()]), as well as models for
#' monthly data ([monthglm()]), and the case-crossover method to
#' control for seasonality ([casecross()]).
#'
#' `season` aims to fill an important gap in the software by providing a
#' range of tools for analysing seasonal data. The examples are based on health
#' data, but the functions are equally applicable to any data with a seasonal
#' pattern.
#'
#' @name season-package
#' @aliases season-package season
#' @docType package
#' @importFrom grDevices gray
#' @importFrom graphics axis box hist lines par plot points polygon rug text
#' @author Adrian Barnett <a.barnett@qut.edu.au>\cr Peter Baker\cr Nicholas Tierney
#'
#' Maintainer: Adrian Barnett <a.barnett@qut.edu.au>
#' @references Barnett, A.G., Dobson, A.J. (2010) *Analysing Seasonal
#' Health Data*. Springer. \doi{doi:10.1007/978-3-642-10748-1}
#' @keywords internal package ts models
"_PACKAGE"


utils::globalVariables(
  c(
    "time",
    "terms",
    "case_num",
    "dow",
    "dow.x",
    "dow.y",
    "group",
    "id",
    "match_day",
    "match_day.x",
    "match_day.y",
    "window_num",
    "window_num.x",
    "window_num.y",
    "value"
  )
)
