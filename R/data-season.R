#' Australian Football League (AFL) Players' Birthdays for the 2009 Season
#'
#' The data are:
#'   a) the monthly frequencies of birthdays and an expected number
#'     based on monthly birth statistics for 1975 to 1991.
#'   b) all 617 players' initials and birthdays (excluding non-Australian
#'     born players).
#'
#' @format A list with the following 5 variables:
#'   * month: integer month (1 to 12)
#'   * players: number of players born in each month (12 observations)
#'   * expected: expected number of players born in each month (12 observations)
#'   * initials: player initials (617 observations)
#'   * dob: date of birth in date format (617 observations; year-month-day
#'     format)
#' @source Dates of birth from Wikipedia.
#' @examples
#' barplot(AFL$players, names.arg=month.abb)
#'
"AFL"
NULL


#' Cardiovascular Deaths in Los Angeles, 1987--2000
#'
#' Monthly number of deaths from cardiovascular disease in people aged 75 and
#' over in Los Angeles for the years 1987 to 2000.
#'
#'
#' @format A data frame with 168 observations on the following 8 variables:
#'   * year: year of death
#'   * month: month of death
#'   * yrmon: a combination of year and month: \eqn{year+(month-1)/12}
#'   * cvd: monthly number of CVD deaths
#'   * tmpd: mean monthly temperature (degrees Fahrenheit)
#'   * pop: Los Angeles population aged 75+ in the year 2000 (this value is
#'     constant as only one year was available, but in general the population
#'     will change over time)
#'   * ndaysmonth: number of days in each month (used as an offset)
#'   * adj: adjusted number of CVD deaths per month using a standardised month
#'     length. Monthly number of CVD deaths multiplied by
#'     (365.25/12)/ndaysmonth. So the standard month length is 30.4 days.
#' @references Samet JM, Dominici F, Zeger SL, Schwartz J, Dockery DW (2000).
#' *The National Morbidity, Mortality, and Air Pollution Study, Part I:
#' Methods and Methodologic Issues*.  Research Report 94, Health Effects
#' Institute, Cambridge MA.
#' @source From the NMMAPS study.
#' @keywords datasets
#' @examples
#'
#' ggplot2::ggplot(CVD, ggplot2::aes(x = yrmon, y = cvd))+
#'   ggplot2::geom_line()+
#'   ggplot2::geom_point(pch=1)+
#'   ggplot2::xlab('Date')+
#'   ggplot2::ylab('Number of CVD deaths per month')
#'
"CVD"
NULL


#' Daily Cardiovascular Deaths in Los Angeles, 1987--2000
#'
#' Daily number of deaths from cardiovascular disease in people aged 75 and
#' over in Los Angeles for the years 1987 to 2000.
#'
#'
#'
#'
#' @format A data frame with 5114 observations on the following 16 variables:
#'   * date: date of death in date format (year-month-day)
#'   * cvd: daily number of CVD deaths
#'   * dow: day of the week (character)
#'   * tmpd: daily mean temperature (degrees Fahrenheit)
#'   * o3mean: daily mean ozone (parts per billion)
#'   * o3tmean: daily trimmed mean ozone (parts per billion)
#'   * Mon: indicator variable for Monday
#'   * Tue: indicator variable for Tuesday
#'   * Wed: indicator variable for Wednesday
#'   * Thu: indicator variable for Thursday
#'   * Fri: indicator variable for Friday
#'   * Sat: indicator variable for Saturday
#'   * month: month (integer from 1 to 12)
#'   * winter: indicator variable for winter
#'   * spring: indicator variable for spring
#'   * summer: indicator variable for summer
#'   * autumn: indicator variable for autumn
#' @references Samet JM, Dominici F, Zeger SL, Schwartz J, Dockery DW (2000).
#' *The National Morbidity, Mortality, and Air Pollution Study, Part I:
#' Methods and Methodologic Issues*. Research Report 94, Health Effects
#' Institute, Cambridge MA.
#' @source From the NMMAPS study.
#' @keywords datasets
#' @examples
#' ggplot2::ggplot(CVDdaily, ggplot2::aes(x = date, y = cvd))+
#'   ggplot2::geom_point(pch=1)+
#'   ggplot2::xlab('Date')+
#'   ggplot2::ylab('Number of CVD deaths')
"CVDdaily"
NULL


#' Exercise Data from Queensland, 2005--2007
#'
#' Exercise data in longitudinal format from a physical activity intervention
#' study in Logan, Queensland. Some subjects were lost to follow-up, so all
#' three visits are not available for all subjects.
#'
#'
#' @format A data frame with 1302 observations on the following 7 variables:
#'   * id: subject number
#'   * visit: visit number (1, 2 or 3)
#'   * date: date of interview (year-month-day)
#'   * year: year of interview
#'   * month: month of interview
#'   * bmi: body mass index at visit 1 (kg/m\eqn{^2})
#'   * walking: walking time per week (in minutes) at each visit
#' @references Eakin E, et al (2009) Telephone counselling for physical
#' activity and diet in type 2 diabetes and hypertension, *Am J of Prev
#' Med*, vol 36, pages 142--9
#' @source From Prof Elizabeth Eakin and colleagues, The University of
#' Queensland, Brisbane.
#' @keywords datasets
#' @examples
#'
#' ggplot2::ggplot(data = exercise, ggplot2::aes(x = factor(month), y = walking)) +
#'   ggplot2::geom_boxplot()+
#'   ggplot2::xlab('Month')+
#'   ggplot2::ylab('Walking time per week (mins)')
#'
"exercise"
NULL


#' Indoor Temperature Data
#'
#' The data are indoor temperatures (in degrees C) for a bedroom and living
#' room in a house in Brisbane, Australia for the dates 10 July 2013 to 3
#' October 2013.  Temperatures were recorded using data loggers which recorded
#' every hour to the nearest 0.5 degrees.
#'
#'
#' @name indoor
#' @docType data
#' @format A `data.frame` with the following 3 variables:
#'   * datetime: date and time in `POSIXlt` format
#'   * living: the living room temperature
#'   * bedroom: the bedroom temperature
#' @source Adrian G Barnett.
#' @keywords datasets
#' @examples
#'
#'res <- cosinor(
#'  bedroom ~ 1,
#'  date = 'datetime',
#'  type = 'hourly',
#'  data = indoor
#')
#'summary(res)
#'
NULL


#' Schizophrenia Births in Australia, 1930--1971
#'
#' Monthly number of babies born with schizophrenia in Australia from 1930 to
#' 1971. The national number of births and number of cases are missing for
#' January 1960 are missing.
#'
#'
#'
#' @format A data frame with 504 observations on the following 6 variables:
#'   * year: year of birth
#'   * month: month of birth
#'   * yrmon: a combination of year and month: \eqn{year+(month-1)/12}
#'   * NBirths: monthly number of births in Australia, used as an offset
#'   * SczBroad: monthly number of schizophrenia births using the broad
#'     diagnostic criteria
#'   * SOI: southern oscillation index
#' @source From Prof John McGrath and colleagues, The University of Queensland,
#' Brisbane.
#' @keywords datasets
#' @examples
#'
#' ggplot2::ggplot(schz, ggplot2::aes(x = yrmon, y = SczBroad))+
#'   ggplot2::geom_line(linewidth=0.1)+
#'   ggplot2::geom_point(pch=1)+
#'   ggplot2::xlab('Date')+
#'   ggplot2::ylab('Number of schizophrenia births')#'
"schz"
NULL

#' Stillbirths in Queensland, 1998--2000
#'
#' Monthly number of stillbirths in Australia from 1998 to 2000. It is a rare
#' event; there are 352 stillbirths out of 60,110 births.  To preserve
#' confidentiality the day of birth has been randomly re-ordered.
#'
#'
#'
#'
#' @format A data frame with 60,110 observations on the following 7 variables:
#'   * dob: date of birth (year-month-day)
#'   * year: year of birth
#'   * month: month of birth
#'   * yrmon: a combination of year and month: \eqn{year+(month-1)/12}
#'   * seifa: SEIFA score, an area level measure of socioeconomic status in
#'     quintiles
#'   * gestation: gestation in weeks
#'   * stillborn: stillborn (yes/no); 1=Yes, 0=No
#' @source From Queensland Health.
#' @examples
#'
#' table(stillbirth$month, stillbirth$stillborn)
#'
"stillbirth"
NULL
