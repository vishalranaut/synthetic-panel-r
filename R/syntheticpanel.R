.simplex <- function(z) {
  u <- sort(z, decreasing = TRUE)
  threshold <- (cumsum(u) - 1) / seq_along(u)
  j <- max(which(u > threshold))
  pmax(z - threshold[j], 0)
}

.weights <- function(x, y, lambda, steps) {
  gram <- crossprod(x) / nrow(x) + diag(lambda, ncol(x))
  target <- drop(crossprod(x, y)) / nrow(x)
  L <- max(eigen(gram, symmetric = TRUE, only.values = TRUE)$values, 1e-12)
  w <- rep(1 / ncol(x), ncol(x))
  for (i in seq_len(steps)) {
    v <- .simplex(w - (drop(gram %*% w) - target) / L)
    delta <- max(abs(v - w))
    w <- v
    if (delta < 1e-9) break
  }
  list(w = w, residual = L * delta, iterations = i)
}

fit_panel <- function(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500) {
  stopifnot(is.matrix(panel), is.numeric(panel), all(is.finite(panel)),
            ncol(panel) >= 2, length(treated) == 1, treated %in% seq_len(ncol(panel)),
            length(pre) == 1, pre == floor(pre), pre >= 4, pre < nrow(panel),
            length(penalties) > 0, all(is.finite(penalties)), all(penalties >= 0),
            length(steps) == 1, is.finite(steps), steps >= 1, steps == floor(steps))
  x <- panel[, -treated, drop = FALSE]
  y <- panel[, treated]
  folds <- seq(max(2, floor(pre * 0.6)), pre - 1)
  learn <- function(l, t) .weights(x[seq_len(t), , drop = FALSE], y[seq_len(t)], l, steps)
  scores <- vapply(penalties, function(l) {
    mean(vapply(folds, function(t) {
      w <- learn(l, t)$w
      (y[t + 1] - sum(x[t + 1, ] * w))^2
    }, numeric(1)))
  }, numeric(1))
  lambda <- penalties[which.min(scores)]
  fit <- learn(lambda, pre)
  list(weights = fit$w, donors = seq_len(ncol(panel))[-treated],
       penalty = lambda, validation = scores, gap = y - drop(x %*% fit$w),
       residual = fit$residual, iterations = fit$iterations)
}

placebo_rank <- function(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500) {
  stopifnot(length(treated) == 1, treated %in% seq_len(ncol(panel)))
  ratios <- vapply(seq_len(ncol(panel)), function(j) {
    g <- fit_panel(panel, j, pre, penalties, steps)$gap
    sqrt(mean(g[-seq_len(pre)]^2)) / max(1e-8, sqrt(mean(g[seq_len(pre)]^2)))
  }, numeric(1))
  list(ratios = ratios, rank_fraction = mean(ratios >= ratios[treated]))
}
