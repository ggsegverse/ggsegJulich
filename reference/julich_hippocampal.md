# Julich-Brain Hippocampal Flatmap Atlas

The hippocampal subfields of the maximum probability map, drawn on
HippUnfold's unfolded hippocampal sheet. The subfields are sampled on
the MNI152NLin2009cAsym surface, the space the Julich-Brain release is
already in, so no registration stands between the source and the sheet.

## Usage

``` r
julich_hippocampal()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (hippocampal).

## Details

The sheet is shown as the source parcellates it, and the source is
uneven: the left subfields fill about half of it against nine tenths on
the right, because the Julich-Brain maps cover the two hippocampi to
different depths. Unlabelled sheet is drawn as backdrop rather than
filled in.

## References

Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic atlas of the
human brain's cytoarchitecture. *Science*, 369(6506):988-992.
[doi:10.1126/science.abb4588](https://doi.org/10.1126/science.abb4588)

DeKraker J, et al. (2022). Automated hippocampal unfolding for
morphometry and subfield segmentation with HippUnfold. *eLife*,
11:e77945.
[doi:10.7554/eLife.77945](https://doi.org/10.7554/eLife.77945)

## See also

Other ggseg_atlases:
[`julich_cortical()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_cortical.md),
[`julich_subcortical()`](https://ggsegverse.github.io/ggsegJulich/reference/julich_subcortical.md)

## Examples

``` r
julich_hippocampal()
#> 
#> ── julich_hippocampal ggseg atlas ──────────────────────────────────────────────
#> Type: hippocampal
#> Regions: 9
#> Hemispheres: left, right
#> Views: flatmap
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi                       region                             label
#> 1   left  hc presubiculum hippocampus  left_hc-presubiculum_hippocampus
#> 2   left             hata hippocampus             left_hata_hippocampus
#> 3   left              ca3 hippocampus              left_ca3_hippocampus
#> 4   left     hc subiculum hippocampus     left_hc-subiculum_hippocampus
#> 5   left  hc prosubiculum hippocampus  left_hc-prosubiculum_hippocampus
#> 6   left hc parasubiculum hippocampus left_hc-parasubiculum_hippocampus
#> 7   left               dg hippocampus               left_dg_hippocampus
#> 8   left              ca2 hippocampus              left_ca2_hippocampus
#> 9   left              ca1 hippocampus              left_ca1_hippocampus
#> 10 right  hc presubiculum hippocampus right_hc-presubiculum_hippocampus
#>                         display
#> 1   hc-presubiculum_hippocampus
#> 2              hata_hippocampus
#> 3               ca3_hippocampus
#> 4      hc-subiculum_hippocampus
#> 5   hc-prosubiculum_hippocampus
#> 6  hc-parasubiculum_hippocampus
#> 7                dg_hippocampus
#> 8               ca2_hippocampus
#> 9               ca1_hippocampus
#> 10  hc-presubiculum_hippocampus
#> ... with 8 more rows
```
