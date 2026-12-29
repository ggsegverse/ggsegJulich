# Create Julich-Brain Hippocampal Flatmap Atlas
#
# Source: https://search.kg.ebrains.eu/instances/
#   ab191c17-8cd8-4622-aaac-eee11b2fa670
# Reference: Amunts K, et al. (2020). Science, 369(6506):988-992.
#
# The maximum probability map data-raw/make_atlas.R builds is already in
# MNI152NLin2009cAsym, one of the templates HippUnfold publishes a surface
# for, so the subfields are sampled in their own space and no registration
# is involved.
#
# Run with: Rscript data-raw/make_hippocampal.R

library(ggseg.extra)
library(ggseg.formats)

# create_hippocampal_from_volume()
stopifnot(packageVersion("ggseg.extra") >= "1.9.9.9209")

source_dir <- here::here("data-raw", "source")
mpm_file <- file.path(source_dir, "julich_mpm.nii.gz")
lut_file <- file.path(source_dir, "julich_LUT.txt")

if (!file.exists(mpm_file)) {
  cli::cli_abort("Run {.file data-raw/make_atlas.R} first to build the map.")
}

lut <- utils::read.table(
  lut_file,
  header = FALSE,
  col.names = c("idx", "label", "R", "G", "B", "A", "kind"),
  stringsAsFactors = FALSE,
  fill = TRUE
)

# The hippocampal atlas is drawn beside the subcortical one, so the subfields
# keep the labels and colours they carry there.
lut$label <- tolower(lut$label)

.julich_hippocampal <- create_hippocampal_from_volume(
  input_volume = mpm_file,
  input_lut = lut[, c("idx", "label", "R", "G", "B")],
  template = "MNI152NLin2009cAsym",
  pattern = "\\(hippocampus\\)",
  atlas_name = "julich_hippocampal"
) |>
  atlas_polish(keep = 0.25, smoothness = 0.4)

cli::cli_alert_info(
  "Hippocampal rows: {length(atlas_labels(.julich_hippocampal))}"
)

sysdata_path <- here::here("R", "sysdata.rda")
load(sysdata_path)
built <- ls(all.names = TRUE, pattern = "^\\.julich_")
save(list = built, file = sysdata_path, compress = "xz", version = 3)
cli::cli_alert_success(
  "Saved {length(built)} atlases to {.path {sysdata_path}}"
)
