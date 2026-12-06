# Server-side tests for the Shiny app. Run from the repo root:  Rscript tests/test_app.R
library(shiny)

app <- shinyAppDir(".")
testServer(app, {
  # A typical versicolor flower
  session$setInputs(sl = 5.8, sw = 3.0, pl = 4.3, pw = 1.3,
                    xvar = "Petal.Length", yvar = "Petal.Width", showAll = TRUE)
  stopifnot(grepl("versicolor", output$prediction))
  stopifnot(output$rangeWarning == "")
  stopifnot(grepl("98.0%", output$modelInfo))            # LOOCV accuracy of LDA on iris

  # Probabilities form a distribution
  post <- pred()$posterior
  stopifnot(abs(sum(post) - 1) < 1e-9, all(post >= 0))

  # A setosa flower with a sepal length outside the data (max 7.9 cm) triggers the warning
  session$setInputs(sl = 8.0, sw = 3.5, pl = 1.4, pw = 0.2)
  stopifnot(grepl("setosa", output$prediction))
  stopifnot(grepl("Sepal Length", output$rangeWarning))

  # Plots render with and without the reference points
  invisible(output$probPlot); invisible(output$scatter)
  session$setInputs(showAll = FALSE)
  invisible(output$scatter)
})
cat("All tests passed\n")
