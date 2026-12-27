# Helpers for the print methods. They write to stdout with the cat_*()
# functions of cli, so capture.output() and sink() work as for print().

cat_field <- function(name, value) {
  cli::cat_line(name, ": ", paste(value, collapse = " "))
}

# Format the rows of an "estimate and interval" table one value at a time, as
# the rows are on different scales.
print_estimates <- function(estimates, digits, ...) {
  estimates[] <- vapply(
    estimates,
    function(x) format(signif(x, digits), digits = digits),
    character(1)
  )
  print(estimates, quote = FALSE, right = TRUE, ...)
}

# Show the call of the user instead of the call inside the package.
print_model <- function(model, call, ...) {
  model$call <- call
  print(model, ...)
}
