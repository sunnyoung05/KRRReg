
#' Predicting the values of y based on the KRR estimator
#'
#' @description
#' This function computes the predicted values of y for
#' new observations based on the fitted KRR estimator.
#'
#' @param model An object of class krr obtained from
#' the \code{\link{krr}} function
#' @param X_new Numeric matrix representing new observations
#' @param ... Additional arguments
#'
#' @return Numeric matrix with predicted values at X_new
#'
#' @name predict
#' @export
#'
#' @examples
#' set.seed(1)
#' n = 150
#' X = matrix(runif(n, -1, 1), ncol = 1)
#' ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)
#' y = ftrue(X[,1]) + rnorm(n, sd = 0.1)
#' fit = krr(X, y, rho = 10, lambda = 0.0001)
#' X_new = matrix(seq(-1, 1, len = 300), ncol = 1)
#' predict(fit, X_new)

predict.krr = function(model, X_new, ...)
{
  X = model$X
  n = nrow(X)

  n_new = nrow(X_new)
  K_new = matrix(0, ncol = n, nrow = n_new)

  for(i in 1:n_new)
    for(j in 1:n)
      K_new[i, j] = exp(-model$rho * sum((X_new[i, ] - X[j, ])^2))

  pred_values = K_new %*% model$coefficients

  return(pred_values)
}
