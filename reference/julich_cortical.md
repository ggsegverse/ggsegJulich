# Julich-Brain Cortical Atlas

Cortical regions from the maximum probability map of 296
cytoarchitectonic probability maps.

## Usage

``` r
julich_cortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cortical).

## References

Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain's cytoarchitecture. *Science*, 369(6506):988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

## See also

Other ggseg_atlases:
[`julich_hippocampal()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_hippocampal.md),
[`julich_subcortical()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_subcortical.md)

## Examples

``` r
julich_cortical()
#> 
#> ── julich_cortical ggseg atlas ─────────────────────────────────────────────────
#> Type: cortical
#> Regions: 126
#> Hemispheres: left, right
#> Views: inferior, lateral, medial, superior
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi                       region                                label
#> 1  left frontal to temporal i gapmap lh_Frontal-to-Temporal-I_GapMap_left
#> 2  left                  area 5l spl                  lh_Area_5L_SPL_left
#> 3  left                  area 7m spl                  lh_Area_7M_SPL_left
#> 4  left                 area 7pc spl                 lh_Area_7PC_SPL_left
#> 5  left                  area 5m spl                  lh_Area_5M_SPL_left
#> 6  left                  area 7p spl                  lh_Area_7P_SPL_left
#> 7  left                 area 5ci spl                 lh_Area_5Ci_SPL_left
#> 8  left                  area 7a spl                  lh_Area_7A_SPL_left
#> 9  left              area op3 poperc              lh_Area_OP3_POperc_left
#> 10 left              area op4 poperc              lh_Area_OP4_POperc_left
#>                         display
#> 1  Frontal-to-Temporal-I_GapMap
#> 2                   Area_5L_SPL
#> 3                   Area_7M_SPL
#> 4                  Area_7PC_SPL
#> 5                   Area_5M_SPL
#> 6                   Area_7P_SPL
#> 7                  Area_5Ci_SPL
#> 8                   Area_7A_SPL
#> 9               Area_OP3_POperc
#> 10              Area_OP4_POperc
#> ... with 242 more rows
```
