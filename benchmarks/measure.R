library(syntheticpanel)
set.seed(4201)
for (k in c(5, 15)) {
  x <- matrix(rnorm(70 * k), 70)
  panel <- cbind(rowMeans(x) + rnorm(70, sd = .05), x)
  tm <- system.time(f <- fit_panel(panel, 1, 50))
  print(c(donors = k, seconds = unname(tm[3]), validation = min(f$validation), residual = f$residual))
}
