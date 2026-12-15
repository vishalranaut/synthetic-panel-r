\name{fit_panel}
\alias{fit_panel}
\alias{placebo_rank}
\title{Counterfactual Panels with Rolling Validation}
\description{Estimate a treatment gap using a convex combination of unaffected donor time series.}
\usage{
fit_panel(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500)
placebo_rank(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500)
}
\arguments{
  \item{panel}{Finite numeric matrix with time in rows and units in columns.}
  \item{treated}{Column index of the target unit.}
  \item{pre}{Number of observations before intervention, at least four.}
  \item{penalties}{Nonnegative ridge penalties to compare.}
  \item{steps}{Maximum gradient iterations for each fit.}
}
\value{The fit returns donor weights, the selected penalty, validation errors, the signed gap and a convergence diagnostic. The placebo function returns all gap ratios and the upper tail rank fraction.}
\details{Donor weights lie on the probability simplex. Each candidate penalty is evaluated on expanding one-step validation windows strictly before intervention.}
\examples{
set.seed(7321)
a <- sin(1:16)
b <- cos(1:16)
x <- cbind(0.4*a + 0.6*b + 2*(1:16 > 12), a, b)
fit_panel(x, 1, 12)$weights
placebo_rank(x, 1, 12)$rank_fraction
}
