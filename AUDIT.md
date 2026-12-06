# Technical Audit — iris-predictor

_Audit date: 2026-12-06 · Scope: Phase 3.5_

## Initial condition
A small, clean Shiny app (LDA classifier + explorer plot) deployed on shinyapps.io.
The code runs. The problems are in evaluation, robustness and documentation.

## Problems found
| # | Problem | Severity |
|---|---|---|
| 1 | No model evaluation. The app shows a confident probability (e.g. "99.99%") but never says how accurate the model is | Medium |
| 2 | Sliders allow values outside the data (sepal length up to 8.0 vs a max of 7.9 in the data; sepal width 4.5 vs 4.4; petal length 7.0 vs 6.9), and extrapolated predictions are shown with no warning | Low |
| 3 | With "Show all flowers" unticked, the legend still listed three species that were no longer drawn | Low |
| 4 | Server function lacked the `session` argument, so the app could not be tested with `shiny::testServer` | Low |
| 5 | No tests, no run instructions, no package requirements in the README | Low |

## Fixes
* Leave-one-out cross-validation (`lda(..., CV = TRUE)`) is computed at start-up and shown
  in the app: **98.0%**. Confusion: 1 versicolor → virginica, 2 virginica → versicolor.
* Warning text appears when any input is outside the observed range of the data.
* Legend matches what is plotted.
* `session` argument added; `tests/test_app.R` covers prediction, probability sums,
  extrapolation warning and plot rendering. GitHub Actions workflow runs it.
* README: model, accuracy, run and test instructions.

## Tests performed
* `Rscript tests/test_app.R`: all assertions pass (R 4.3, shiny, MASS).
* App launched with `shiny::runApp()` and served its page over HTTP (title and 4 sliders present).

## Remaining limitations
* 150 flowers, 3 species: a teaching data set. Probabilities near 100% reflect how
  separable iris is, not real-world field accuracy.
* The deployed shinyapps.io version must be redeployed to pick up these changes.
