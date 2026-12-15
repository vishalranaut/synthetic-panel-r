library(syntheticpanel)
set.seed(721)
a <- rnorm(30)
b <- rnorm(30)
p <- cbind(0.75 * a + 0.25 * b + 4 * (1:30 > 20), a, b)
f <- fit_panel(p, 1, 20)
stopifnot(max(abs(f$weights - c(.75, .25))) < 1e-6, max(abs(f$gap[21:30] - 4)) < 1e-5)
p[21:30,] <- 100
other <- fit_panel(p, 1, 20)
stopifnot(identical(f$weights, other$weights), identical(f$validation, other$validation),
          fit_panel(p[, 1:2], 1, 20)$weights == 1,
          placebo_rank(matrix(0, 7, 3), 1, 5)$rank_fraction == 1,
          inherits(try(fit_panel(p, 1, 30), silent = TRUE), "try-error"))
