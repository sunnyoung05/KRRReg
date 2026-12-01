
#' Fitting Kernel Ridge Regression estimator
#'
#' @description
#' This function computes the coefficients of the kernel
#' ridge regression estimator using the Gaussian kernel.
#'
#' @param X Numeric matrix representing training data
#' @param y Numeric vector representing response values
#' @param rho Numeric value representing the Gaussian kernel parameter
#' @param lambda Numeric value representing the penalty parameter
#'
#' @return An object of class krr containing the estimated
#' coefficients, fitted values, rho, X and y.
#'
#' @name fit
#' @export
#'
#' @examples
#' set.seed(1)
#' n = 150
#' X = matrix(runif(n, -1, 1), ncol = 1)
#' ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)
#' y = ftrue(X[,1]) + rnorm(n, sd = 0.1)
#' fit = krr(X, y, rho = 10, lambda = 0.0001)

krr = function(X, y, rho = 1, lambda = 0.0001)
{
  n = nrow(X)
  K = matrix(0, ncol = n, nrow = n)

  for(i in 1:n)
    for(j in 1:n)
      K[i, j] = exp(-rho * sum((X[i, ] - X[j, ])^2))

  coef_hat = solve(K + diag(lambda, n), y)

  rslt = list("coefficients" = coef_hat,
              "fitted_values" = K %*% coef_hat,
              "rho" = rho,
              "X" = X,
              "y" = y)

  class(rslt) = "krr"

  return(rslt)
}
