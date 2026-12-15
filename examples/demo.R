library(syntheticpanel)
set.seed(7321)
a <- sin(1:16)
b <- cos(1:16)
x <- cbind(0.4 * a + 0.6 * b + 2 * (1:16 > 12), a, b)
fit_panel(x, 1, 12)$weights
placebo_rank(x, 1, 12)$rank_fraction
