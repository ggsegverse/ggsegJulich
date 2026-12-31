#' Julich-Brain Cortical Atlas
#'
#' Cortical regions from the maximum probability map of 296
#' cytoarchitectonic probability maps.
#'
#' @family ggseg_atlases
#' @family cortical_atlases
#'
#' @references Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic
#'   atlas of the human brain's cytoarchitecture. *Science*, 369(6506):988-992.
#'   \doi{10.1126/science.abb4588}
#' @return A [ggseg.formats::ggseg_atlas] object (cortical).
#' @export
#' @examples
#' julich_cortical()
# nolint next: object_usage_linter.
julich_cortical <- function() .julich_cortical

#' Julich-Brain Subcortical Atlas
#'
#' Subcortical regions from the maximum probability map of 296
#' cytoarchitectonic probability maps.
#'
#' @family ggseg_atlases
#' @family subcortical_atlases
#'
#' @references Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic
#'   atlas of the human brain's cytoarchitecture. *Science*, 369(6506):988-992.
#'   \doi{10.1126/science.abb4588}
#' @return A [ggseg.formats::ggseg_atlas] object (subcortical).
#' @export
#' @examples
#' julich_subcortical()
# nolint next: object_usage_linter.
julich_subcortical <- function() .julich_subcortical

#' Julich-Brain Hippocampal Flatmap Atlas
#'
#' The hippocampal subfields of the maximum probability map, drawn on
#' HippUnfold's unfolded hippocampal sheet. The subfields are sampled on the
#' MNI152NLin2009cAsym surface, the space the Julich-Brain release is already
#' in, so no registration stands between the source and the sheet.
#'
#' The sheet is shown as the source parcellates it, and the source is uneven:
#' the left subfields fill about half of it against nine tenths on the right,
#' because the Julich-Brain maps cover the two hippocampi to different
#' depths. Unlabelled sheet is drawn as backdrop rather than filled in.
#'
#' @family ggseg_atlases
#' @family hippocampal_atlases
#'
#' @references Amunts K, et al. (2020). Julich-Brain: A 3D probabilistic
#'   atlas of the human brain's cytoarchitecture. *Science*, 369(6506):988-992.
#'   \doi{10.1126/science.abb4588}
#' @references DeKraker J, et al. (2022). Automated hippocampal unfolding for
#'   morphometry and subfield segmentation with HippUnfold. *eLife*, 11:e77945.
#'   \doi{10.7554/eLife.77945}
#' @return A [ggseg.formats::ggseg_atlas] object (hippocampal).
#' @export
#' @examples
#' julich_hippocampal()
# nolint next: object_usage_linter.
julich_hippocampal <- function() .julich_hippocampal
