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

original <- cbind(sin(1:12), cos(1:12), 1:12)
changed <- original
changed[9:12, 1] <- changed[9:12, 1] + 25
before <- fit_panel(original, 1, 8)
after <- fit_panel(changed, 1, 8)
stopifnot(identical(before$weights, after$weights),
          identical(before$validation, after$validation),
          max(abs(after$gap - before$gap - c(rep(0, 8), rep(25, 4)))) < 1e-9)
