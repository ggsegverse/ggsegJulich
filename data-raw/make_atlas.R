# Create Julich-Brain Cytoarchitectonic Atlas
#
# Source: https://search.kg.ebrains.eu/instances/
#   ab191c17-8cd8-4622-aaac-eee11b2fa670
# Reference: Amunts K, et al. (2020). Science, 369(6506):988-992.
# Date obtained: 2026-03-28
#
# Run with: Rscript data-raw/make_atlas.R

library(ggseg.extra)
library(ggseg.formats)

Sys.setenv(FREESURFER_HOME = "/Applications/freesurfer/7.4.1")

# lut_classify_anatomy() and atlas_smooth(method = "chaikin").
stopifnot(packageVersion("ggseg.extra") >= "1.9.9.9031")

source_dir <- here::here("data-raw", "source")
pmap_file <- file.path(
  source_dir,
  "JULICH_BRAIN_CYTOARCHITECTONIC_MAPS_2_9_MNI152_2009C_NONL_ASYM.pmaps.nii.gz"
)
label_file <- file.path(
  source_dir,
  "JULICH_BRAIN_CYTOARCHITECTONIC_MAPS_2_9_MNI152_2009C_NONL_ASYM.txt"
)

# ── Create maximum probability map ───────────────────────────────
mpm_file <- file.path(source_dir, "julich_mpm.nii.gz")

if (!file.exists(mpm_file)) {
  cli::cli_alert_info("Creating maximum probability map from 4D pmaps...")
  vol <- RNifti::readNifti(pmap_file)
  dims <- dim(vol)
  mpm <- array(0L, dim = dims[1:3])

  for (i in seq_len(dims[1])) {
    slice <- vol[i, , , ]
    max_prob <- apply(slice, c(1, 2), max)
    max_idx <- apply(slice, c(1, 2), which.max)
    max_idx[max_prob == 0] <- 0L
    mpm[i, , ] <- max_idx
  }

  out <- RNifti::asNifti(mpm, reference = vol)
  RNifti::writeNifti(out, mpm_file)
  n_regions <- length(unique(as.vector(mpm[mpm > 0])))
  cli::cli_alert_success("MPM written with {n_regions} regions")
}

# ── Classify labels by anatomy ────────────────────────────────────
label_names <- gsub(
  " ",
  "_",
  gsub("^[0-9]+ '|'$", "", readLines(label_file)[-1])
)
structure_of <- function(labels) {
  sub("^[lr]h_", "", sub("_(left|right)$", "", labels))
}

# What the source release says the atlas must carry, in the names the
# pipeline gives them on the way out. IF (Amygdala) never wins the
# maximum probability map, so it has no voxels to project; anything else
# going missing is a pipeline fault, which the reconciliation below
# aborts on. The tests hold the shipped atlas to the same list, so it
# goes to them as a fixture.
expected_absent <- paste0("IF_(Amygdala)_", c("left", "right"))
stopifnot(all(expected_absent %in% label_names))
expected_labels <- sort(
  ggseg.extra:::sanitize_label(setdiff(label_names, expected_absent))
)
writeLines(
  expected_labels,
  here::here("tests", "testthat", "source-labels.txt")
)

lut <- lut_classify_anatomy(
  mpm_file,
  data.frame(
    idx = seq_along(label_names),
    label = label_names,
    stringsAsFactors = FALSE
  )
)

# ── Editorial overrides ───────────────────────────────────────────
# The eight deep cerebellar nuclei are anatomically cerebellar, and the
# classifier says so. But a ggsegverse cerebellar atlas is a SUIT
# flatmap: create_cerebellar_from_volume() samples the volume at the
# vertices of the SUIT *cortical* surface, and these nuclei sit in the
# cerebellar white matter. Sent down that pipeline they are smeared over
# whatever cerebellar cortex lies nearest; in the subcortical slices they
# read correctly as nuclei.
cerebellar_nuclei <- paste0(
  rep(
    c("Dorsal_Dentate", "Ventral_Dentate", "Interposed", "Fastigial"),
    each = 2
  ),
  "_Nucleus_(Cerebellum)_",
  c("left", "right")
)

# Id5 and Ch 123 came back cortical on one side and subcortical on the
# other, and a structure that lands in two atlases renders as half a brain
# in each. Id5 is insular cortex; the Ch nuclei are basal forebrain.
forced_cortical <- c(
  paste0("Area_Id5_(Insula)_", c("left", "right")),
  # A GapMap fills cortex between mapped areas; the classifier sends this
  # one subcortical, where it swamped the basal ganglia slices.
  paste0("Frontal-to-Temporal-II_(GapMap)_", c("left", "right"))
)
forced_subcortical <- c(
  paste0("Ch_123_(Basal_Forebrain)_", c("left", "right")),
  cerebellar_nuclei
)
stopifnot(all(c(forced_cortical, forced_subcortical) %in% lut$label))

# These two vectors are the only statement of the override. They go to
# the pipeline as arguments, which is the path that decides, and into
# `type` so the lookup table on disk describes the atlas that was built.
lut$type[lut$label %in% forced_cortical] <- "cortical"
lut$type[lut$label %in% forced_subcortical] <- "subcortical"
# The classifier judges thin areas against aparc+aseg one side at a time, and
# on the 2009c grid many come back white_matter on one side or both. Julich
# has no white-matter regions, so a structure's grey-matter side decides,
# and a structure grey on neither side is cortex.
types_by_structure <- split(lut$type, structure_of(lut$label))
for (structure in names(types_by_structure)) {
  grey <- setdiff(unique(types_by_structure[[structure]]), "white_matter")
  if (length(grey) == 1L) {
    lut$type[structure_of(lut$label) == structure] <- grey
  }
}
lut$type[lut$type == "white_matter"] <- "cortical"

stopifnot(
  # A structure whose two sides disagree would be split across atlases.
  all(tapply(lut$type, structure_of(lut$label), dplyr::n_distinct) == 1L),
  # Nothing is left for the cerebellar pipeline to build.
  !any(lut$type == "cerebellar")
)

# ── Palette ───────────────────────────────────────────────────────
# Julich-Brain's own colours, from the siibra configuration for release
# v2.9 (FZJ-INM1-BDA/siibra-configurations, parcellations/
# julichbrain_v2_9_0.json), one per structure and shared by its two sides.
# A few areas carry the source's placeholder red or green; that is the
# atlas as published, so it is kept.
siibra <- read.csv(here::here("data-raw", "palettes", "julich_siibra_v2_9.csv"))
colours <- siibra$colour[match(structure_of(lut$label), siibra$structure)]
stopifnot(!anyNA(colours))
lut[c("R", "G", "B")] <- as.data.frame(t(grDevices::col2rgb(colours)))
lut$A <- 0L
write_lut(lut, file.path(source_dir, "julich_LUT.txt"))

# ── Create atlas ──────────────────────────────────────────────────
atlases <- create_wholebrain_from_volume(
  input_volume = mpm_file,
  input_lut = lut,
  atlas_name = "julich",
  output_dir = "data-raw",
  force_type = list(
    cortical = forced_cortical,
    subcortical = forced_subcortical
  ),
  context_opts = list(silhouette = "aseg"),
  # Intermediates are cached by step, not by LUT content, so a changed
  # lookup table would otherwise be ignored on a re-run.
  skip_existing = FALSE,
  cleanup = FALSE
)

# ── Reconcile labels in against regions out ───────────────────────
built <- c(
  ggseg.formats::atlas_labels(atlases$cortical),
  ggseg.formats::atlas_labels(atlases$subcortical)
)
missing <- setdiff(expected_labels, sub("^[lr]h_", "", built))
if (length(missing) > 0) {
  cli::cli_abort("{length(missing)} label{?s} reached no atlas: {missing}")
}

# ── Polish geometry ───────────────────────────────────────────────
# Simplify first, so the smoothing has the last word on the outline.
#
# The `cortex` context is a sulcal ribbon where every gyral crown and
# sulcal fragment is a contour ring of its own, so simplifying it costs
# rings rather than only vertices: `keep = 0.5` leaves 92 of the
# ribbon's 122 rings, where `keep = 0.85` leaves 113. The rings that go
# are small crowns and sulcal fragments, deleted outright rather than
# simplified. That is a deliberate trade: the context is a silhouette to
# read structures against, not an anatomical claim, and the smoother
# outline reads better than the busier one. Chaikin's corner cutting
# takes off the voxel staircase without moving the rings that remain;
# the default `close` method dilates and then erodes, which fattens the
# ribbon until adjacent sulci merge.
#
# The structures are the opposite case: solid nuclei with nothing
# interior to lose, so they take the firmer simplification and `close`.
.julich_cortical <- atlases$cortical |>
  atlas_simplify(keep = 0.3) |>
  atlas_smooth(smoothness = 0.4)

.julich_subcortical <- atlases$subcortical |>
  atlas_simplify(keep = 0.5, pattern = ggseg.formats::context()) |>
  atlas_smooth(
    smoothness = 0.35,
    pattern = ggseg.formats::context(),
    method = "chaikin"
  ) |>
  atlas_simplify(keep = 0.25, exclude = ggseg.formats::context()) |>
  atlas_smooth(smoothness = 0.4, exclude = ggseg.formats::context()) |>
  # Three slabs of the seven draw all 44 structures between them, one of
  # each plane. The other four repeated what these already show.
  atlas_view_keep(c("axial_2", "coronal_1"))

undrawn <- ggseg.formats::atlas_undrawn(.julich_subcortical)
if (length(undrawn)) {
  cli::cli_abort(c(
    "The kept slabs no longer draw every structure.",
    "x" = "Undrawn: {.val {undrawn}}"
  ))
}

cli::cli_alert_info(
  "Cortical rows: {length(ggseg.formats::atlas_labels(.julich_cortical))}"
)
cli::cli_alert_info(
  "Subcortical rows: {length(ggseg.formats::atlas_labels(.julich_subcortical))}"
)

usethis::use_data(
  .julich_cortical,
  .julich_subcortical,
  overwrite = TRUE,
  compress = "xz",
  internal = TRUE
)
