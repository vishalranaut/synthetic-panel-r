library(syntheticpanel)
set.seed(102)

# Permuting the controls changes their order but not the counterfactual.
d <- matrix(rnorm(100), 20, 5)
d[, 1] <- .35 * d[, 2] + .65 * d[, 4] + rnorm(20, sd = .01)
a <- fit_panel(d, 1, 14)
b <- fit_panel(d[, c(1, 5, 3, 2, 4)], 1, 14)
stopifnot(abs(sum(a$weights) - 1) < 1e-10, all(a$weights >= 0),
          max(abs(a$gap - b$gap)) < 1e-7, a$penalty == b$penalty)
zero <- fit_panel(matrix(0, 10, 4), 1, 8)
stopifnot(max(abs(zero$weights - 1 / 3)) < 1e-9)
