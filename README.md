# Iris Species Predictor & Explorer

A Shiny app that predicts the species of an iris flower (setosa, versicolor or virginica)
from four measurements, and shows where the flower sits among the 150 flowers of the
classic iris data set.

- **Live app:** https://ysco3m-zhaina-abdulla.shinyapps.io/iris-predictor/
- **Model:** Linear Discriminant Analysis (`MASS::lda`) on all four measurements.
  Leave-one-out cross-validated accuracy: **98%** (3 of 150 flowers misclassified, all
  versicolor ↔ virginica). The app computes and displays this at start-up.
- **Files:**
  - `ui.R`: sliders, axis selectors, and tabs with built-in documentation.
  - `server.R`: fits the model, predicts from the slider values, and warns when a value is outside the range of the training data.
  - `tests/test_app.R`: server tests using `shiny::testServer`.

## Run locally
```r
install.packages(c("shiny", "MASS"))
shiny::runGitHub("iris-predictor", "ZhainaJ")
# or, from a clone of this repository:
shiny::runApp()
```

## Tests
```bash
Rscript tests/test_app.R
```

Course project for *Developing Data Products* (Johns Hopkins University, Coursera).
