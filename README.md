
<!-- README.md is generated from README.Rmd. Please edit that file -->

# KRRReg

<!-- badges: start -->
<!-- badges: end -->

The goal of KRRReg is to fit a kernel ridge regression estimator based
on a set of data $\{(x_i, y_i)\}_{i=1}^n$ using the Gaussian kernel.

## Installation

You can install the development version of KRRReg from GitHub with:

``` r
# install.packages("pak")
pak::pak("sunnyoung05/KRRReg")
```

## Example

This is a basic example which shows how to fit a kernel ridge regression
estimator and predict the response values for new observations.

### Data generation

``` r
library(KRRReg)

set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)
y = ftrue(X[,1]) + rnorm(n, sd = 0.1)
```

### Model fitting

``` r
fit = krr(X, y, rho = 10, lambda = 0.0001)
```

### Prediction

``` r
n_new = 300
X_new = matrix(seq(-1, 1, len = n_new), ncol = 1)
y_preds = predict(fit, X_new)
```

### Visualization

``` r
library(ggplot2)

data_plot = data.frame(x = X[,1], y = y)
krr_plot = data.frame(x = X_new[,1], y = y_preds[,1])

ggplot() +
  geom_point(data = data_plot, aes(x = x, y = y)) +
  geom_line(data = krr_plot, color = "blue",
            linewidth = 1.2, aes(x, y)) +
  labs(title = "Kernel Ridge Regression",
       x = "x", y = "y")
```

<img src="man/figures/README-unnamed-chunk-6-1.png" alt="" width="100%" />
