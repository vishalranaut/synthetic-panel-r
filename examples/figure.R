library(syntheticpanel)
set.seed(2607)
destination <- commandArgs(trailingOnly = TRUE)
file <- if (length(destination)) destination[1] else "docs/example.png"
png(file, width = 1440, height = 720, res = 144, bg = "#FAFBF9")
ink <- "#152E43"
teal <- "#087D77"
rust <- "#C84B27"
gold <- "#E2B040"
muted <- "#536878"
fog <- "#DDE7E8"
par(family = "sans", fg = ink, col = ink, col.lab = muted, col.axis = muted,
    mar = c(4.1, 4.8, 4.8, 1.6), las = 1, mgp = c(2.7, .65, 0), tcl = 0)
heading <- function(title, subtitle) {
  mtext(title, side = 3, line = 2.58, adj = 0, cex = 1.32, font = 2, col = ink)
  mtext(subtitle, side = 3, line = 1.06, adj = 0, cex = .91, col = muted)
}
canvas <- function(x, y, xlab, ylab, ticks = TRUE) {
  plot(x, y, type = "n", axes = FALSE, xlab = "", ylab = "")
  abline(h = axTicks(2), col = fog)
  if (ticks) axis(1)
  axis(2)
  mtext(xlab, 1, line = 2.4, cex = .94, col = muted)
  mtext(ylab, 2, line = 3.3, cex = .94, col = muted, las = 0)
}

t <- 1:60
pool <- cbind(sin(t / 5), cos(t / 8), t / 50)
target <- drop(pool %*% c(.4, .3, .3)) + rnorm(60, sd = .035) + .7 * (t > 40)
fit <- fit_panel(cbind(target, pool), 1, 40)
control <- target - fit$gap
canvas(range(t), range(target, control), "Week", "Standardized response")
heading("A synthetic comparison series", "Donor weights were fixed before the simulated intervention in week 41.")
abline(v = 40.5, lty = 3, col = muted)
lines(t, target, col = rust, lwd = 2.6)
lines(t, control, col = teal, lty = 2, lwd = 2.4)
legend("topleft", c("Observed", "Synthetic control"), col = c(rust, teal),
       lty = c(1, 2), lwd = 2.6, bty = "n", cex = .9)
invisible(dev.off())
