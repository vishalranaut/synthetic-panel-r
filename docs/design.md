# Counterfactual Panels with Rolling Validation

Donor weights lie on the probability simplex. Each candidate penalty is evaluated on expanding one-step validation windows strictly before intervention.

## Model and diagnostics

Minimize mean squared prediction error plus a squared weight penalty. Project a gradient step onto the simplex by locating the positive support of a sorted vector. The spectral norm supplies a global step bound. A large projected residual after the iteration budget warns that the solution is approximate.

The placebo routine refits the entire procedure with each column taking its turn as the treated unit. It ranks the post-to-pre root mean square gap ratio against those pseudo-interventions. Ratios are unstable with tiny pre-period error, so the denominator has a numerical floor. This descriptive comparison assumes comparable units and may be distorted by spillovers. It cannot establish causality on its own.
