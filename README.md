

<!-- README.md is generated from README.qmd. Please edit that file -->

# ggsegJulich

<!-- badges: start -->

[![R-CMD-check](https://github.com/ggsegverse/ggsegJulich/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/ggsegverse/ggsegJulich/actions/workflows/R-CMD-check.yaml)
[![r-universe](https://ggseg.r-universe.dev/badges/ggsegJulich.png)](https://ggseg.r-universe.dev/ggsegJulich)
<!-- badges: end -->

Julich-Brain Cytoarchitectonic Atlas for the ggsegverse.

## Installation

We recommend installing the ggseg-atlases through the ggseg
[r-universe](https://ggseg.r-universe.dev/ui#builds):

``` r
options(repos = c(
  ggseg = "https://ggseg.r-universe.dev",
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
library(ggsegJulich)
library(ggplot2)

ggplot() +
  geom_brain(
    atlas = julich_cortical(),
    mapping = aes(fill = label),
    position = position_brain(hemi ~ view),
    show.legend = FALSE
  ) +
  scale_fill_manual(values = julich_cortical()$palette, na.value = "grey") +
  theme_void()
```

<img src="man/figures/README-cortical-1.png" style="width:100.0%" />

## Subcortical atlas

``` r
ggplot() +
  geom_brain(
    atlas = julich_subcortical(),
    mapping = aes(fill = label),
    position = position_brain(. ~ view),
    show.legend = FALSE
  ) +
  scale_fill_manual(values = julich_subcortical()$palette, na.value = "grey") +
  theme_void()
```

<img src="man/figures/README-subcortical-1.png" style="width:100.0%" />

## Data source

Amunts K et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain’s cytoarchitecture. *Science*, 369(6506), 988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

Data obtained from [EBRAINS Knowledge
Graph](https://search.kg.ebrains.eu/instances/ab191c17-8cd8-4622-aaac-eee11b2fa670).
