

<!-- README.md is generated from README.qmd. Please edit that file -->

# ggsegJulich <img src="man/figures/logo.png" align="right" height="138.5" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/ggsegverse/ggsegJulich/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ggsegverse/ggsegJulich/actions/workflows/R-CMD-check.yaml)
[![r-universe](https://ggsegverse.r-universe.dev/badges/ggsegJulich.png)](https://ggsegverse.r-universe.dev/ggsegJulich)
<!-- badges: end -->

Julich-Brain Cytoarchitectonic Atlas for the ggsegverse.

## Installation

We recommend installing the ggseg-atlases through the ggseg
[r-universe](https://ggsegverse.r-universe.dev/#builds):

``` r
options(repos = c(
  ggsegverse = "https://ggsegverse.r-universe.dev",
  CRAN = "https://cloud.r-project.org"
))

install.packages("ggsegJulich")
```

You can install this package from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("ggsegverse/ggsegJulich")
```

## Cortical atlas

``` r
library(ggseg)
library(ggseg.formats)
library(ggsegJulich)
plot(julich_cortical())
```

<img src="man/figures/README-cortical-1.png" style="width:100.0%" />

## Subcortical atlas

``` r
plot(julich_subcortical())
```

<img src="man/figures/README-subcortical-1.png" style="width:100.0%" />

## Data source

Amunts K et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain’s cytoarchitecture. *Science*, 369(6506), 988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

Data obtained from [EBRAINS Knowledge
Graph](https://search.kg.ebrains.eu/instances/ab191c17-8cd8-4622-aaac-eee11b2fa670).
