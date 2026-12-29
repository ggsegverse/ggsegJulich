describe("julich_cortical atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(julich_cortical(), "ggseg_atlas")
    expect_s3_class(julich_cortical(), "cortical_atlas")
  })

  it("is valid", {
    expect_true(is_ggseg_atlas(julich_cortical()))
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "julich_cortical-2d",
      ggseg::brain_test_plot(julich_cortical())
    )
  })
})

describe("julich_subcortical atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(julich_subcortical(), "ggseg_atlas")
  })

  it("is valid", {
    expect_true(is_ggseg_atlas(julich_subcortical()))
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "julich_subcortical-2d",
      ggseg::brain_test_plot(julich_subcortical())
    )
  })
})

describe("julich_hippocampal atlas", {
  it("is a ggseg_atlas", {
    expect_s3_class(julich_hippocampal(), "ggseg_atlas")
  })

  it("is valid", {
    expect_true(is_ggseg_atlas(julich_hippocampal()))
  })

  it("renders with ggseg", {
    skip_if_not_installed("ggseg")
    expect_doppelganger(
      "julich_hippocampal-2d",
      ggseg::brain_test_plot(julich_hippocampal())
    )
  })

  it("draws every subfield the sheet samples, on both sheets", {
    core <- atlas_core(julich_hippocampal())
    expect_identical(nrow(core), 18L)
    expect_setequal(core$hemi, c("left", "right"))
    expect_length(unique(core$region), 9L)
  })

  it("reunites subfields the volume atlases split between them", {
    # Julich files presubiculum and parasubiculum as cortical and the rest
    # as subcortical, so the sheet is the only place the whole hippocampus
    # is drawn together. Every one of its regions is still a region one of
    # the volume atlases names, never a spelling invented here.
    hippo <- unique(atlas_regions(julich_hippocampal()))
    cortical <- atlas_regions(julich_cortical())
    subcortical <- atlas_regions(julich_subcortical())
    expect_true(all(hippo %in% c(cortical, subcortical)))
    expect_setequal(
      intersect(hippo, cortical),
      c("hc presubiculum hippocampus", "hc parasubiculum hippocampus")
    )
  })
})

describe("region split", {
  it("keeps the cytoarchitectonic areas cortical", {
    regions <- unique(atlas_regions(julich_cortical()))
    expect_length(regions, 126)
    patterns <- c("^area 7p spl", "^area op3 poperc", "^area pf ipl")
    expect_true(all(vapply(
      patterns,
      function(p) any(grepl(p, regions)),
      logical(1)
    )))
  })

  it("puts no region in both atlases", {
    expect_length(
      intersect(
        atlas_regions(julich_cortical()),
        atlas_regions(julich_subcortical())
      ),
      0
    )
  })

  it("draws each region once per hemisphere it reaches", {
    core <- atlas_core(julich_cortical())
    expect_false(anyDuplicated(core[c("hemi", "label")]) > 0)
    expect_identical(nrow(core), 252L)
  })

  it("keeps hippocampus, amygdala and metathalamus subcortical", {
    regions <- unique(atlas_regions(julich_subcortical()))
    expect_length(regions, 21)
    expect_true(any(grepl("hippocampus", regions, fixed = TRUE)))
    expect_true(any(grepl("amygdala", regions, fixed = TRUE)))
    expect_true(any(grepl("metathalamus", regions, fixed = TRUE)))
  })

  it("carries the eight deep cerebellar nuclei in the subcortical atlas", {
    nuclei <- "dentate|interposed|fastigial"
    expect_length(
      grep(nuclei, atlas_core(julich_subcortical())$region, value = TRUE),
      8
    )
    expect_false(any(grepl(nuclei, atlas_regions(julich_cortical()))))
  })
})

describe("source coverage", {
  it("carries every region the source release parcellates", {
    source_labels <- readLines(test_path("source-labels.txt"))
    built <- sub(
      "^[lr]h_",
      "",
      c(atlas_labels(julich_cortical()), atlas_labels(julich_subcortical()))
    )
    # A stale atlas shipped alongside a moved-on pipeline shows up here as
    # regions the source has and the atlas does not, and set equality
    # catches an invented region the same way. `source-labels.txt` is
    # written from the release's own label list by `data-raw/make_atlas.R`,
    # less IF (Amygdala), which never wins the maximum probability map and
    # so has no voxels to project - its absence is asserted by the same
    # comparison.
    expect_setequal(unique(built), source_labels)
  })
})

describe("palette", {
  expect_structure_colour <- function(atlas) {
    palette <- atlas_palette(atlas)
    expect_false(anyNA(palette))
    core <- atlas_core(atlas)
    structure <- core$region[match(names(palette), core$label)]
    by_structure <- split(unname(palette), structure)
    # siibra's v2.9 colours repeat placeholder red and green on five areas.
    expect_gt(length(unique(palette)), 0.9 * length(by_structure))
    expect_true(all(vapply(
      by_structure,
      function(x) length(unique(x)) == 1L,
      logical(1)
    )))
  }

  it("gives each cortical structure one colour, both hemispheres", {
    expect_structure_colour(julich_cortical())
  })

  it("gives each subcortical structure one colour, both hemispheres", {
    expect_structure_colour(julich_subcortical())
  })
})

describe("subcortical geometry", {
  it("keeps the sulcal detail the context is simplified down to", {
    rings <- ring_vertices(julich_subcortical(), context = TRUE)
    # Per kept view: the aseg ribbon keeps about 30 rings, 15 of them
    # interior, after the build's `keep = 0.5`; the structures' own `keep`
    # would leave under 10, so these floors catch the outline collapsing
    # into a blob.
    n_views <- length(atlas_views(julich_subcortical()))
    expect_gt(nrow(rings) / n_views, 25)
    expect_gt(sum(rings$subgroup > 1) / n_views, 12)
  })

  it("leaves the structures smooth rather than faceted", {
    rings <- ring_vertices(julich_subcortical(), context = FALSE)
    expect_gt(stats::median(rings$vertices), 20)
  })
})
