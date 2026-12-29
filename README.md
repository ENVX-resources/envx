Welcome
================

<!-- README.md is generated from README.Rmd. Please edit that file -->

<!-- badges: start -->

<!-- badges: end -->

The `envx` package aims to be a one-stop package for ENVX1002 and
ENVX2001 students at the University of Sydney. It installs all the
packages you need for the course, and provides a set of functions to
help you with your assignments and tutorials.

**The package is still under development. It currently contains
tutorials for ENVX1002 (Weeks 1 to 12).**

[Contributing notes for the development team.](CONTRIBUTING.md)

## Installation

You can install the development version of envx from
[GitHub](https://github.com/) with:

``` r
install.packages("remotes")
remotes::install_github("ENVX-resources/envx")
```

## Tutorials

The `envx` package includes a set of tutorials which accompany your
labs. You can list the available tutorials with the `list_tutorials()`
function:

``` r
library(envx)
#> Package 'envx' version 0.0.0.9015
#> 
#> For tutorials, type `list_tutorials()`
list_tutorials()
#> 1: ENVX1002 Week 01 Tutorial - Tutorial 01 Getting started - R, RStudio and projects
#> 2: ENVX1002 Week 02 Tutorial - Tutorial 02 Importing data and using functions
#> 3: ENVX1002 Week 03 Tutorial - Week 03a: Creating scientific reports with Quarto
#> 4: ENVX1002 Week 04 Tutorial - Week 04: Normal distribution and CLT
#> 5: ENVX1002 Week 05 Tutorial - Hypothesis testing and 1-sample t-tests
#> 6: ENVX1002 Week 06 Tutorial - Two-sample t-tests
#> 7: ENVX1002 Week 07 Tutorial - Non-parametric tests
#> 8: ENVX1002 Week 08 Tutorial - Non-parametric tests
#> 9: ENVX1002 Week 09 Tutorial - Correlation
#> 10: ENVX1002 Week 10 Tutorial - Simple linear regression
#> 11: ENVX1002 Week 11 Tutorial - Multiple linear regression
#> 12: ENVX1002 Week 12 Tutorial - Nonlinear models
```

In an interactive R session you will see a menu: enter the number of the
tutorial you would like to open, or `0` to cancel. You can also open a
tutorial directly by its number, e.g. `list_tutorials(2)`.
