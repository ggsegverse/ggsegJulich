# Julich-Brain Subcortical Atlas

Subcortical regions from the maximum probability map of 296
cytoarchitectonic probability maps.

## Usage

``` r
julich_subcortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (subcortical).

## References

Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain's cytoarchitecture. *Science*, 369(6506):988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

## See also

Other ggseg_atlases:
[`julich_cortical()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_cortical.md),
[`julich_hippocampal()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_hippocampal.md)

## Examples

``` r
julich_subcortical()
#> 
#> ── julich_subcortical ggseg atlas ──────────────────────────────────────────────
#> Type: subcortical
#> Regions: 21
#> Hemispheres: left, right
#> Views: axial_2, coronal_1
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (meshes)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi                 region                        label
#> 1   left ch 123 basal forebrain  Ch_123_Basal_Forebrain_left
#> 2  right ch 123 basal forebrain Ch_123_Basal_Forebrain_right
#> 3   left   ch 4 basal forebrain    Ch_4_Basal_Forebrain_left
#> 4  right   ch 4 basal forebrain   Ch_4_Basal_Forebrain_right
#> 5   left            lb amygdala             LB_Amygdala_left
#> 6  right            lb amygdala            LB_Amygdala_right
#> 7   left            cm amygdala             CM_Amygdala_left
#> 8  right            cm amygdala            CM_Amygdala_right
#> 9   left            sf amygdala             SF_Amygdala_left
#> 10 right            sf amygdala            SF_Amygdala_right
#>                   display
#> 1  Ch_123_Basal_Forebrain
#> 2  Ch_123_Basal_Forebrain
#> 3    Ch_4_Basal_Forebrain
#> 4    Ch_4_Basal_Forebrain
#> 5             LB_Amygdala
#> 6             LB_Amygdala
#> 7             CM_Amygdala
#> 8             CM_Amygdala
#> 9             SF_Amygdala
#> 10            SF_Amygdala
#> ... with 32 more rows
```
