# ggsegJulich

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

![](reference/figures/README-cortical-1.png)

## Subcortical atlas

``` r

plot(julich_subcortical())
```

![](reference/figures/README-subcortical-1.png)

## Data source

Amunts K et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain’s cytoarchitecture. *Science*, 369(6506), 988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

Data obtained from [EBRAINS Knowledge
Graph](https://search.kg.ebrains.eu/instances/ab191c17-8cd8-4622-aaac-eee11b2fa670).
