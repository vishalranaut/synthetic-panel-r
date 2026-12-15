# synthetic-panel-r

Estimate a treatment gap using a convex combination of unaffected donor time series.

Donor weights lie on the probability simplex. Each candidate penalty is evaluated on expanding one-step validation windows strictly before intervention.

![A synthetic comparison series](docs/example.png)

## How sensitive is a treatment gap to the donor pool?

With 15 donor columns and 50 pre-intervention observations, the selected penalty gave a rolling mean squared prediction error of 0.00231. This score is computed entirely before the intervention.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(syntheticpanel)
set.seed(7321)
a <- sin(1:16)
b <- cos(1:16)
x <- cbind(0.4*a + 0.6*b + 2*(1:16 > 12), a, b)
fit_panel(x, 1, 12)$weights
placebo_rank(x, 1, 12)$rank_fraction
```

The fit returns donor weights, the selected penalty, validation errors, the signed gap and a convergence diagnostic. The placebo function returns all gap ratios and the upper tail rank fraction.

## API

- `fit_panel(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500)`
- `placebo_rank(panel, treated, pre, penalties = c(0, 0.01, 0.1), steps = 1500)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/fit_panel.Rd) documents each argument.

## Verification evidence

A planted 75/25 mixture should recover a gap of four. Replacing every post-period observation must leave weights and validation scores unchanged. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).
